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
    public class TransactionService : BaseCRUDService<TransactionResponse, TransactionSearch, Transakcija25062025, TransactionRequest, TransactionRequest>, ITransactionService
    {
        public TransactionService(eCommerceDbContext context, IMapper mapper) : base(context, mapper)
        {
        }

        protected override TransactionResponse MapToResponse(Transakcija25062025 entity)
        {
            entity = _context.Transactions.Include(a => a.User).Include(a => a.Category).First(a => a.Id == entity.Id);
            return base.MapToResponse(entity);
        }

        protected override IQueryable<Transakcija25062025> ApplyFilter(IQueryable<Transakcija25062025> query, TransactionSearch search)
        {
            if (search.CategoryId != null)
            {
                query = query.Where(q => q.CategoryId == search.CategoryId);
            }

            if (search.CreatedFrom != null)
            {
                query = query.Where(q => q.CreatedAt >= search.CreatedFrom);
            }

            if (search.CreatedTo != null)
            {
                query = query.Where(q => q.CreatedAt <= search.CreatedTo);
            }

            return base.ApplyFilter(query, search);
        }

        protected override async Task BeforeInsert(Transakcija25062025 entity, TransactionRequest request)
        {
            entity.Status = Model.TransactionStatus.Planned;

            var category = await _context.TransactionCategories.Where(a => request.CategoryId == a.Id).FirstOrDefaultAsync();
            if(category == null)
            {
                throw new UserException("Category not valid");
            }

            if(category.Type == "Rashod")
            {
                var user = await _context.Users.FirstOrDefaultAsync(a => a.Id == request.UserId);

                if (user == null)
                {
                    throw new UserException("User not valid");
                }

                var limit = _context.FinancialLimits.Where(l => l.UserId == request.UserId && l.CategoryId == request.CategoryId).FirstOrDefault();
                

                if (limit != null)
                {
                    var transactions = _context.Transactions.Include(a => a.Category)
                        .Where(a => a.UserId == request.UserId && a.CreatedAt.Month == request.CreatedAt.Month && a.CreatedAt.Year == request.CreatedAt.Year && a.Category!.Type == "Rashod").Select(a => a.Amount).Sum();

                    if(transactions + request.Amount > limit.Limit)
                    {
                        throw new UserException("Can't save transaction, you will be over the limit");
                    }

                }
            }

            await base.BeforeInsert(entity, request);
        }

        protected override async Task BeforeUpdate(Transakcija25062025 entity, TransactionRequest request)
        {
            if(entity.Status != request.Status)
            {
                var user = _context.Users.FirstOrDefault(a => a.Id == request.UserId);
                _context.TransactionLog.Add(new TransakcijaLog25062025()
                {
                    ChangedAt = DateTime.Now,
                    NewStatus = request.Status,
                    OldStatus = entity.Status,
                    UserChanged = user?.Username ?? "",
                    UserChangedId = request.UserId,
                });

                await _context.SaveChangesAsync();
            }

            await base.BeforeUpdate(entity, request);
        }

        public async Task<float> CheckLimit(TransactionRequest request)
        {
            var category = await _context.TransactionCategories.Where(a => request.CategoryId == a.Id).FirstOrDefaultAsync();
            if (category == null)
            {
                throw new UserException("Category not valid");
            }

            if (category.Type == "Rashod")
            {
                var user = await _context.Users.FirstOrDefaultAsync(a => a.Id == request.UserId);

                if (user == null)
                {
                    throw new UserException("User not valid");
                }

                var limit = _context.FinancialLimits.Where(l => l.UserId == request.UserId && l.CategoryId == request.CategoryId).FirstOrDefault();


                if (limit != null)
                {
                    var transactions = _context.Transactions.Include(a => a.Category)
                        .Where(a => a.UserId == request.UserId && a.CreatedAt.Month == request.CreatedAt.Month && a.CreatedAt.Year == request.CreatedAt.Year && a.Category!.Type == "Rashod").Select(a => a.Amount).Sum();

                    return (transactions + request.Amount) / limit.Limit;
                }
            }
            return 0f;
        }
    }
}
