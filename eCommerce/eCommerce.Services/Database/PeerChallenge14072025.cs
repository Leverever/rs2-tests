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
        public int IzazivacId { get; set; }

        [ForeignKey(nameof(IzazivacId))]
        public User? Izazivac { get; set; }
        public int IzazvanId { get; set; }

        [ForeignKey(nameof(IzazvanId))]
        public User? Izazvan { get; set; }
        public int ChallengeId { get; set; }

        [ForeignKey(nameof(ChallengeId))]
        public Challenge14072025? Challenge { get; set; }
        public ChallengeType ChallengeType { get; set; }
        public DateTime IzazovKreiran { get; set;}
    }
}
