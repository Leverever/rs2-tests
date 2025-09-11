using System;
using System.Collections.Generic;
using System.Text;

namespace eCommerce.Model.SearchObjects
{
    public class UserChallengeSearchObject : BaseSearchObject
    {
        public ChallengeStatus? ChallengeStatus { get; set; }
        public ChallengeType? ChallengeType { get; set; }
        public DateTime? CreatedAt { get; set; }
    }
}
