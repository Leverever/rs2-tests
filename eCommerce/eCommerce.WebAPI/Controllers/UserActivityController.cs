using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services;
using Microsoft.AspNetCore.Mvc;

namespace eCommerce.WebAPI.Controllers
{
    public class UserActivityController : BaseCRUDController<UserActivityResponse, UserActivitySearch, UserActivityRequest, UserActivityRequest>
    {
        private readonly IUserActivityService service;

        public UserActivityController(IUserActivityService service) : base(service)
        {
            this.service = service;
        }

        [HttpPut("status/{id}")]
        public async Task<IActionResult> ChangeStatus([FromRoute] int id, CancellationToken cancellation)
        {
            return Ok(await service.ChangeStatus(id));
        }
    }
}
