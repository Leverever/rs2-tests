using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services.Database;
using MapsterMapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services
{
    public class ChallengeService : BaseService<ChallengeResponse, BaseSearchObject, Challenge14072025>, IChallengeService
    {
        public ChallengeService(eCommerceDbContext context, IMapper mapper) : base(context, mapper)
        {
        }
    }
}
