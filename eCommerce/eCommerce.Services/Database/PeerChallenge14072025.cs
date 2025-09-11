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
    public class PeerChallenge14072025
    {
        [Key]
        public int Id { get; set; }
        public int ChallengerId { get; set; }

        [ForeignKey(nameof(ChallengerId))]
        public User? Challenger { get; set; }
        public int ChallengedId { get; set; }

        [ForeignKey(nameof(ChallengedId))]
        public User? Challenged { get; set; }
        public int ChallengeId { get; set; }

        [ForeignKey(nameof(ChallengeId))]
        public Challenge14072025? Challenge { get; set; }
        public PeerStatus Status { get; set; }
        public DateTime CreatedAt { get; set; }
        public string Message { get; set; } = string.Empty;
    }
}
