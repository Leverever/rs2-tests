using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Text;

namespace eCommerce.Model.Responses
{
    public class UserChallengeResponse
    {
        public int Id { get; set; }
        public int UserId { get; set; }
        public UserResponse? User { get; set; }
        public int ChallengeId { get; set; }
        public ChallengeResponse? Challenge { get; set; }
        public DateTime AcceptedDate { get; set; }
        public int Progress { get; set; }
        public ChallengeStatus Status { get; set; }
        public DateTime? FinishedDate { get; set; }
        public string? RewardTitle { get; set; }
        public string? RewardType { get; set; }
    }
}
