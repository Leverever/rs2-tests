using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services;
using Microsoft.AspNetCore.Mvc;

namespace eCommerce.WebAPI.Controllers
{
    public class TransactionController : BaseCRUDController<TransactionResponse, TransactionSearch, TransactionRequest, TransactionRequest>
    {
        private readonly ITransactionService service;

        public TransactionController(ITransactionService service) : base(service)
        {
            this.service = service;
        }

        [HttpGet("limit")]
        public async Task<IActionResult> CheckLimit([FromQuery] TransactionRequest request)
        {
            return Ok(await service.CheckLimit(request));
        }
    }
}
