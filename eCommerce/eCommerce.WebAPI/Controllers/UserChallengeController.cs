using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services;
using Microsoft.AspNetCore.Mvc;

namespace eCommerce.WebAPI.Controllers
{
    public class UserChallengeController : BaseCRUDController<UserChallengeResponse, UserChallengeSearchObject, UserChallengeRequest, UserChallengeRequest>
    {
        public UserChallengeController(IUserChallengeService service) : base(service)
        {
        }
    }
}
