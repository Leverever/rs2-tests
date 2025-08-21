using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace eCommerce.WebAPI.Controllers
{
    public class MoodTrackerController : BaseCRUDController<MoodTrackerResponse, MoodTrackerSearchObject, MoodTrackerInsertOrUpdateResponse, MoodTrackerInsertOrUpdateResponse>
    {
        IMoodTrackerService _moodTrackerService;
        public MoodTrackerController(IMoodTrackerService service) : base(service)
        {
            _moodTrackerService = service;
        }

        [HttpGet("moods")]
        [AllowAnonymous]
        public async Task<IActionResult> GetMoods(CancellationToken cancellationToken)
        {
            return Ok(await _moodTrackerService.GetMoodsAsync());
        }
        
    }
}
