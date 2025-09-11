using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services;
using Microsoft.AspNetCore.Mvc;

namespace eCommerce.WebAPI.Controllers
{
    public class PeerChallengeController : BaseCRUDController<PeerChallengeResponse, PeerChallengeSearchObject, PeerChallengeRequest, PeerChallengeRequest>
    {
        public IPeerChallengeService Service { get; }
        public PeerChallengeController(IPeerChallengeService service) : base(service)
        {
            Service = service;
        }

        [HttpPut("accept/{id}")]
        public async Task<IActionResult> AcceptChallenge([FromRoute] int id)
        {
            await Service.AcceptChallenge(id);
            return Ok();
        }
    }
}
