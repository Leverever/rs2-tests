using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services;
using eCommerce.Services.Database;
using Microsoft.AspNetCore.Mvc;

namespace eCommerce.WebAPI.Controllers
{
    public class ChallengeController : BaseController<ChallengeResponse, BaseSearchObject>
    {
        public ChallengeController(IChallengeService service) : base(service)
        {
        }
    }
}
