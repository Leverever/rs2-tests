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
    public class FITPasosService : BaseCRUDService<FITPasosResponse, FITPasosSearchObject, FITPasos, FITPasosRequest, FITPasosRequest>, IFITPasosService
    {
        public FITPasosService(eCommerceDbContext context, IMapper mapper) : base(context, mapper)
        {
        }

        protected override IQueryable<FITPasos> ApplyFilter(IQueryable<FITPasos> query, FITPasosSearchObject search)
        {
            query = query.Include(f => f.User);

            if(search.UserId != null) 
            {
                query = query.Where(f => f.UserId == search.UserId);
            }

            if (search.ValidUntil != null)
            {
                query = query.Where(f => f.ValidUntil <= search.ValidUntil);
            }

            return base.ApplyFilter(query, search);
        }

        protected override Task BeforeInsert(FITPasos entity, FITPasosRequest request)
        {
            entity.IssuedAt = DateTime.Now;
            return base.BeforeInsert(entity, request);
        }

        protected override FITPasosResponse MapToResponse(FITPasos entity)
        {
            entity = _context.FITPasosi.Include(f => f.User).First(f => f.Id == entity.Id);
            return base.MapToResponse(entity);
        }
    }
}
