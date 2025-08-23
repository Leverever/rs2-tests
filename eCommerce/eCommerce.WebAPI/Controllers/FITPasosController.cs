using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services;
using Microsoft.AspNetCore.Mvc;

namespace eCommerce.WebAPI.Controllers
{
    public class FITPasosController : BaseCRUDController<FITPasosResponse, FITPasosSearchObject, FITPasosRequest, FITPasosRequest>
    {
        public FITPasosController(IFITPasosService service) : base(service)
        {
        }
    }
}
