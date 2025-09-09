using eCommerce.Model;
using eCommerce.Model.Responses;
using eCommerce.Services.Database;
using eCommerce.Services.ProductStateMachine;
using MapsterMapper;
using Microsoft.Extensions.DependencyInjection;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services.UserActivityStateMachine
{
    public class BaseActivityState
    {
        protected readonly IServiceProvider _serviceProvider;
        protected readonly eCommerceDbContext _context;
        protected readonly IMapper _mapper;

        public BaseActivityState(IServiceProvider serviceProvider, eCommerceDbContext context, IMapper mapper)
        {
            _serviceProvider = serviceProvider;
            _context = context;
            _mapper = mapper;

        }

        public virtual async Task<UserActivityResponse> ChangeStatus(int id)
        {
            throw new UserException("Not allowed");
        }

        public BaseActivityState GetActivityState(ActivityStatus status)
        {
            switch (status)
            {
                case ActivityStatus.Assigned:
                    return _serviceProvider.GetService<AssignedActivityState>();
                case ActivityStatus.InProgress:
                    return _serviceProvider.GetService<InProgressActivityState>();
                default:
                    return this;
            }
        }
    }
}
