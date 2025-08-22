using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services;
using Microsoft.AspNetCore.Mvc;

namespace eCommerce.WebAPI.Controllers
{

    public class ToDoController : BaseCRUDController<ToDoResponse, ToDoSearchObject, ToDoInsertOrUpdateRequest, ToDoInsertOrUpdateRequest>
    {
        public ToDoController(IToDoService service) : base(service)
        {
        }
    }
}
