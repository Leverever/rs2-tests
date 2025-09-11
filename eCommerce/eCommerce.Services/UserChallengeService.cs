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
    public class UserChallengeService : BaseCRUDService<UserChallengeResponse, UserChallengeSearchObject, UserChallenge14072025, UserChallengeRequest, UserChallengeRequest>, IUserChallengeService
    {
        public UserChallengeService(eCommerceDbContext context, IMapper mapper) : base(context, mapper)
        {
        }

        protected override IQueryable<UserChallenge14072025> ApplyFilter(IQueryable<UserChallenge14072025> query, UserChallengeSearchObject search)
        {
            if(search.ChallengeType != null)
            {
                query = query.Include(a => a.Challenge).Where(a => a.Challenge!.Type == search.ChallengeType);
            }

            if (search.ChallengeStatus != null)
            {
                query = query.Where(a => a.Status == search.ChallengeStatus);
            }

            if (search.CreatedAt != null)
            {
                query = query.ToList().Where(a => search.CreatedAt.Value.Subtract(a.AcceptedDate).Days < 1).AsQueryable();
            }


            return base.ApplyFilter(query, search);
        }

        protected override UserChallengeResponse MapToResponse(UserChallenge14072025 entity)
        {
            entity = _context.UserChallenges.Include(x => x.Challenge).Include(x => x.User).First(a => a.Id == entity.Id);
            return base.MapToResponse(entity);
        }

        public override async Task<UserChallengeResponse?> UpdateAsync(int id, UserChallengeRequest request)
        {
            var entity = await _context.UserChallenges.FindAsync(id);
            if (entity == null)
                return null;

            if(entity.Status != Model.ChallengeStatus.Finished || entity.Status != Model.ChallengeStatus.Quit)
            {
                entity.Status = request.ChallengeStatus;
                entity.Progress = request.Progress;

                if (request.ChallengeStatus == Model.ChallengeStatus.Finished)
                {
                    var reward = await _context.Rewards.Where(a => a.ChallengeId == entity.ChallengeId).ToListAsync();

                    foreach (var r in reward)
                    {
                        if(r.Criteria >= entity.Progress)
                        {
                            entity.RewardTitle = r.Name;
                            entity.RewardType = r.RewardType;
                            break;
                        }
                    }
                }
                else
                {
                    entity.RewardTitle = null;
                    entity.RewardType = null;
                }
            }

            await _context.SaveChangesAsync();
            return MapToResponse(entity);
        }
    }
}
