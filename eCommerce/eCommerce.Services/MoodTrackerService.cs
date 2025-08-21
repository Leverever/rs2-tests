using eCommerce.Model;
using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services.Database;
using MapsterMapper;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services
{


    public class MoodTrackerService :
        BaseCRUDService<MoodTrackerResponse, MoodTrackerSearchObject, MoodTracker, MoodTrackerInsertOrUpdateResponse, MoodTrackerInsertOrUpdateResponse>,
        IMoodTrackerService
    {
        public List<string> moods = new List<string>() { "Sretan", "Tužan", "Uzbuđen", "Umoran", "Pod stresom" };
        public MoodTrackerService(eCommerceDbContext db, IMapper mapper) : base(db, mapper)
        {
        }

        public Task<List<string>> GetMoodsAsync()
        {
            return Task.FromResult(moods);
        }

        protected override async Task BeforeInsert(MoodTracker entity, MoodTrackerInsertOrUpdateResponse request)
        {
            await base.BeforeInsert(entity, request);

            if (!moods.Contains(request.Value))
            {
                throw new UserException("Invalid mood");
            }

            if (_context.Moods.AsEnumerable().Where(m => DateOnly.FromDateTime(m.CreatedAt) == DateOnly.FromDateTime(request.CreatedAt)).Count() >= 2)
            {
                throw new UserException($"Reached mood limit for the day {request.CreatedAt.ToShortDateString()}");
            }
        }

        protected override MoodTrackerResponse MapToResponse(MoodTracker entity)
        {
            entity = _context.Moods.Where(m => m.Id == entity.Id).Include(m => m.User).First();
            return base.MapToResponse(entity);
        }

        protected override IQueryable<MoodTracker> ApplyFilter(IQueryable<MoodTracker> query, MoodTrackerSearchObject search)
        {
            if (search.UserId != null)
            {
                query = query.Where(m => m.UserId == search.UserId);
            }

            if (search.Value != null)
            {
                query = query.Where(m => m.Value == search.Value);
            }

            if (search.StartDate != null)
            {
                query = query.Where(m => m.CreatedAt > search.StartDate);
            }

            if (search.EndDate != null)
            {
                query = query.Where(m => m.CreatedAt < search.EndDate);
            }

            query = query.OrderByDescending(m => m.CreatedAt);

            return base.ApplyFilter(query, search);
        }

    }
}
