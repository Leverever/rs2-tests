using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services.Database
{

    public enum ChallengeType
    {
        Fizicki,
        Edukativan,
        Drustveni
    }

    public class Challenge14072025
    {
        [Key]
        public int Id { get; set; }
        public string Naziv { get; set; } = string.Empty;
        public int PraviloUspjeha { get; set; }
        public ChallengeType Tip { get; set; }

    }
}
