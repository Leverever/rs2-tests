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
    public class ToDoService : BaseCRUDService<ToDoResponse, ToDoSearchObject, ToDo4924, ToDoInsertOrUpdateRequest, ToDoInsertOrUpdateRequest>, IToDoService
    {
        public ToDoService(eCommerceDbContext context, IMapper mapper) : base(context, mapper)
        {
        }

        protected override async Task BeforeInsert(ToDo4924 entity, ToDoInsertOrUpdateRequest request)
        {
            entity.Status = Model.ToDoStatus.U_Toku;
            await base.BeforeInsert(entity, request);
        }

        protected override IQueryable<ToDo4924> ApplyFilter(IQueryable<ToDo4924> query, ToDoSearchObject search)
        {
            if (search.UserId != null)
            {
                query = query.Where(td => td.UserId == search.UserId);
            }

            if (search.ValidUntil != null)
            {
                query = query.Where(td => td.RealizationDate <= search.ValidUntil);
            }

            if(search.Status != null)
            {
                query = query.Where(td => td.Status == search.Status);
            }

            return base.ApplyFilter(query, search);
        }

        protected override ToDoResponse MapToResponse(ToDo4924 entity)
        {
            entity = _context.ToDos.Where(td => td.Id == entity.Id).Include(td => td.User).First();
            return base.MapToResponse(entity);
        }
    }
}
