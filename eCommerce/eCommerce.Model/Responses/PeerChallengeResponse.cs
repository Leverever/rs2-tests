using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Text;

namespace eCommerce.Model.Responses
{
    public class PeerChallengeResponse
    {
        public int Id { get; set; }
        public int ChallengerId { get; set; }
        public UserResponse? Challenger { get; set; }
        public int ChallengedId { get; set; }
        public UserResponse? Challenged { get; set; }
        public int ChallengeId { get; set; }
        public ChallengeResponse? Challenge { get; set; }
        public string Message { get; set; } = string.Empty;
        public PeerStatus Status { get; set; }
        public DateTime CreatedAt { get; set; }
    }
}
