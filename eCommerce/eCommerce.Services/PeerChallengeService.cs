using eCommerce.Model;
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
    public class PeerChallengeService : BaseCRUDService<PeerChallengeResponse, PeerChallengeSearchObject, PeerChallenge14072025, PeerChallengeRequest, PeerChallengeRequest>, IPeerChallengeService
    {
        public PeerChallengeService(eCommerceDbContext context, IMapper mapper) : base(context, mapper)
        {
        }

        protected override PeerChallengeResponse MapToResponse(PeerChallenge14072025 entity)
        {
            entity = _context.PeerChallenges.Include(a => a.Challenger).Include(a => a.Challenged).Include(a => a.Challenge).First(a => a.Id == entity.Id);
            return base.MapToResponse(entity);
        }

        protected override IQueryable<PeerChallenge14072025> ApplyFilter(IQueryable<PeerChallenge14072025> query, PeerChallengeSearchObject search)
        {
            if (search.ChallengedId != null)
            {
                query = query.Where(a => a.ChallengedId == search.ChallengedId);
            }

            if (search.Status != null)
            {
                query = query.Where(a => a.Status == search.Status);
            }

            return base.ApplyFilter(query, search);
        }

        protected override async Task BeforeInsert(PeerChallenge14072025 entity, PeerChallengeRequest request)
        {
            if(await _context.PeerChallenges.AnyAsync(a => a.ChallengeId == request.ChallengeId && a.ChallengedId == request.ChallengedId && a.ChallengerId == request.ChallengerId))
            {
                throw new UserException("Challenge between these users exists already");
            }

            await base.BeforeInsert(entity, request);
        }

        public async Task AcceptChallenge(int id)
        {
            var e = await _context.PeerChallenges.FirstOrDefaultAsync(a => a.Id == id);

            if(e == null)
            {
                throw new UserException("Challenge not found.");
            }

            e.Status = PeerStatus.Accepted;

            _context.UserChallenges.Add(new UserChallenge14072025()
            {
                ChallengeId = e.ChallengeId,
                AcceptedDate = DateTime.Now,
                Progress = 0,
                Status = ChallengeStatus.Accepted,
                UserId = e.ChallengedId
            });

            await _context.SaveChangesAsync();
        }
    }
}
