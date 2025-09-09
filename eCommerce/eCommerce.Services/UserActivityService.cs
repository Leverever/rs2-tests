using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services.Database;
using MapsterMapper;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services
{
    public class UserActivityService : BaseCRUDService<UserActivityResponse, UserActivitySearchObject, UserActivityIB123321, ActivityInsertOrUpdateRequest, ActivityInsertOrUpdateRequest>, IUserActivityService
    {
        public UserActivityService(eCommerceDbContext context, IMapper mapper) : base(context, mapper)
        {
        }

        protected override IQueryable<UserActivityIB123321> ApplyFilter(IQueryable<UserActivityIB123321> query, UserActivitySearchObject search)
        {
            if(search.ActivityStatus != null)
            {
                query = query.Where(a => a.Status == search.ActivityStatus);
            }
            return base.ApplyFilter(query, search);
        }

        protected override UserActivityResponse MapToResponse(UserActivityIB123321 entity)
        {
            entity = _context.UserActivities.Where(e => e.Id == entity.Id).Include(a => a.User).Include(a => a.Activity).First();
            return base.MapToResponse(entity);
        }

        protected override Task BeforeInsert(UserActivityIB123321 entity, ActivityInsertOrUpdateRequest request)
        {
            entity.Status = Model.ActivityStatus.Assigned;
            entity.DateAssigned = DateTime.Now;
            return base.BeforeInsert(entity, request);
        }

        protected override async Task BeforeUpdate(UserActivityIB123321 entity, ActivityInsertOrUpdateRequest request)
        {
            entity = await _context.UserActivities.Include(e => e.Activity).Include(e => e.User).Where(e => e.Id == entity.Id).FirstAsync();
            if(request.ChangeStatus)
            {
                if (entity.Status == Model.ActivityStatus.Assigned)
                {
                    if (DateTime.Now > entity.Activity!.DueDate)
                    {
                        entity.Status = Model.ActivityStatus.Cancelled;
                    }
                    else
                    {
                        entity.Status = Model.ActivityStatus.InProgress;
                    }
                }
                else if (entity.Status == Model.ActivityStatus.InProgress)
                {
                    if (DateTime.Now > entity.Activity!.DueDate)
                    {
                        entity.Status = Model.ActivityStatus.Cancelled;
                    }
                    else
                    {
                        entity.Status = Model.ActivityStatus.Completed;

                        entity.CompletedAt = DateTime.Now;

                        var reward = await _context.RewardRules.Where(r => r.ActivityId == entity.ActivityId).ToListAsync();

                        foreach (var r in reward) 
                        {
                            if(DateTime.Now.Subtract(entity.DateAssigned).Days <= r.MaxDaysToComplete)
                            {
                                entity.RewardTitle = r.RewardTitle;
                                entity.RewardedAt = DateTime.Now;
                                entity.NumberOfPoints = r.NumberOfPoints;
                            }
                            break;
                        }
                    }
                }
            }

            await base.BeforeUpdate(entity, request);
        }
    }
}
