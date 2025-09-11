using eCommerce.Model;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services.Database
{
    public class UserChallenge14072025
    {
        [Key]
        public int Id { get; set; }
        public int UserId { get; set; }

        [ForeignKey(nameof(UserId))]
        public User? User { get; set; }
        public int ChallengeId { get; set; }

        [ForeignKey(nameof(ChallengeId))]
        public Challenge14072025? Challenge { get; set; }
        public DateTime AcceptedDate { get; set; }
        public int Progress { get; set; }
        public ChallengeStatus Status { get; set; }
        public DateTime? FinishedDate { get; set; }
        public string? RewardTitle { get; set; }
        public string? RewardType { get; set; }
    }
}
