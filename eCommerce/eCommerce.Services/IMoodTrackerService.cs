using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services
{
    public interface IMoodTrackerService : ICRUDService<MoodTrackerResponse, MoodTrackerSearchObject, MoodTrackerInsertOrUpdateResponse, MoodTrackerInsertOrUpdateResponse>
    {
        public Task<List<string>> GetMoodsAsync();
    }
}
