using eCommerce.Model;
using eCommerce.Model.Responses;
using eCommerce.Services.Database;
using MapsterMapper;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services.UserActivityStateMachine
{
    public class AssignedActivityState : BaseActivityState
    {
        public AssignedActivityState(IServiceProvider serviceProvider, eCommerceDbContext context, IMapper mapper) : base(serviceProvider, context, mapper)
        {
        }

        public override async Task<UserActivityResponse> ChangeStatus(int id)
        {
            var a = await _context.UserActivities.Include(a => a.User).Include(a => a.Activity).FirstOrDefaultAsync(a => a.Id == id);

            if(a == null)
            {
                throw new UserException("No activity found");
            }

            if (a.Activity!.DueDate > DateTime.UtcNow)
            {
                a.Status = ActivityStatus.InProgress;
            }
            else
            {
                a.Status = ActivityStatus.Cancelled;
            }

            await _context.SaveChangesAsync();

            return _mapper.Map<UserActivityResponse>(a);
        }
    }
}
