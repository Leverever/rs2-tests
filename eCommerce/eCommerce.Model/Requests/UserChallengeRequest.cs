using System;
using System.Collections.Generic;
using System.Text;

namespace eCommerce.Model.Requests
{
    public class UserChallengeRequest
    {
        public ChallengeStatus ChallengeStatus { get; set; }
        public int Progress { get; set; }
    }
}
