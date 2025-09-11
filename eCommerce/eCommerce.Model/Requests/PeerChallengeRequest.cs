using eCommerce.Model.Responses;
using System;
using System.Collections.Generic;
using System.Text;

namespace eCommerce.Model.Requests
{
    public class PeerChallengeRequest
    {
        public int ChallengerId { get; set; }
        public int ChallengedId { get; set; }
        public int ChallengeId { get; set; }
        public string Message { get; set; } = string.Empty;
    }
}
