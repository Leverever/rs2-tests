using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services;
using Microsoft.AspNetCore.Mvc;

namespace eCommerce.WebAPI.Controllers
{
    public class TransactionCategoryController : BaseController<TransactionCategoryResponse, BaseSearchObject>
    {
        public TransactionCategoryController(ITransactionCategoryService service) : base(service)
        {
        }
    }
}
