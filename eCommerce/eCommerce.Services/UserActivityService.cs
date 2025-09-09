using eCommerce.Model;
using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services.Database;
using eCommerce.Services.UserActivityStateMachine;
using MapsterMapper;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services
{
    public class UserActivityService : BaseCRUDService<UserActivityResponse, UserActivitySearch, UserActivityIB123321, UserActivityRequest, UserActivityRequest>, IUserActivityService
    {
        private BaseActivityState _initialState;

        public UserActivityService(eCommerceDbContext context, IMapper mapper, BaseActivityState initialState) : base(context, mapper)
        {
            this._initialState = initialState;
        }

        protected override UserActivityResponse MapToResponse(UserActivityIB123321 entity)
        {
            entity = _context.UserActivities.Include(a => a.Activity).Include(a => a.User).First(a => a.Id == entity.Id);
            return base.MapToResponse(entity);
        }

        protected override IQueryable<UserActivityIB123321> ApplyFilter(IQueryable<UserActivityIB123321> query, UserActivitySearch search)
        {
            if(search.ActivityStatus != null)
            {
                query = query.Where(a => a.Status == search.ActivityStatus);
            }

            return base.ApplyFilter(query, search);
        }

        protected override Task BeforeInsert(UserActivityIB123321 entity, UserActivityRequest request)
        {
            entity.DateAssigned = DateTime.Now;
            entity.Status = Model.ActivityStatus.Assigned;
            return base.BeforeInsert(entity, request);
        }

        public async Task<UserActivityResponse> ChangeStatus(int id)
        {
            var a = await _context.UserActivities.Include(a => a.User).Include(a => a.Activity).FirstOrDefaultAsync(a => a.Id == id);

            if (a == null)
            {
                throw new UserException("No activity found");
            }

            var state = _initialState.GetActivityState(a!.Status);
            return await state.ChangeStatus(id);
        }
    }
}
