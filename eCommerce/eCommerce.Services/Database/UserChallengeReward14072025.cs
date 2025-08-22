using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services.Database
{
    public class UserChallengeReward14072025
    {
        [Key]
        public int Id { get; set; }
        public int RewardId { get; set; }

        [ForeignKey(nameof(RewardId))]
        public ChallengeReward14072025? ChallengeReward14072025 { get; set; }
        public int UserChallengeId { get; set; }

        [ForeignKey(nameof(UserChallengeId))]
        public UserChallenge14072025? UserChallenge { get; set; }
    }
}
