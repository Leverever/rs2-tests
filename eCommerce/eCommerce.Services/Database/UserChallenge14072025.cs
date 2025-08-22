using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services.Database
{
    public enum ChallengeStatus
    {
        Prihvacen,
        UToku,
        Zavrseno,
        Odustao
    }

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
        public DateTime DatumPrihvatanja { get; set; }
        public DateTime VrijemeZavrsetka { get; set; }
        public ChallengeStatus ChallengeStatus { get; set; }
        public int Napredak { get; set; }

    }
}
