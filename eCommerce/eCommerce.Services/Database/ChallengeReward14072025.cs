using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services.Database
{
    public enum RewardType
    {
        Bodovi,
        DigitalniBadge,
        SpecijalnaDozvola
    }

    public class ChallengeReward14072025
    {
        [Key]
        public int Id { get; set; }
        public int ChallengeId { get; set; }

        [ForeignKey(nameof(ChallengeId))]
        public Challenge14072025? Challenge { get; set; }
        public string Naziv { get; set; } = string.Empty;
        public int UslovOsvajanja { get; set; }
    }
}
