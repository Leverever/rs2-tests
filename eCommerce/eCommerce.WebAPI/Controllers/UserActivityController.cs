using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services;
using Microsoft.AspNetCore.Mvc;

namespace eCommerce.WebAPI.Controllers
{
    public class UserActivityController : BaseCRUDController<UserActivityResponse, UserActivitySearchObject, ActivityInsertOrUpdateRequest, ActivityInsertOrUpdateRequest>
    {
        public UserActivityController(IUserActivityService service) : base(service)
        {
        }
    }
}
