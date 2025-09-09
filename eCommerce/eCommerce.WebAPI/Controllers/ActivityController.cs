using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services;

namespace eCommerce.WebAPI.Controllers
{
    public class ActivityController : BaseController<ActivityResponse, BaseSearchObject>
    {
        public ActivityController(IActivityService service) : base(service)
        {
        }
    }
}
