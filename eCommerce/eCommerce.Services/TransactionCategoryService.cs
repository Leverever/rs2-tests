using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services.Database;
using MapsterMapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services
{
    public class TransactionCategoryService : BaseService<TransactionCategoryResponse, BaseSearchObject, KategorijaTransakcije25062025>, ITransactionCategoryService
    {
        public TransactionCategoryService(eCommerceDbContext context, IMapper mapper) : base(context, mapper)
        {
        }
    }
}
