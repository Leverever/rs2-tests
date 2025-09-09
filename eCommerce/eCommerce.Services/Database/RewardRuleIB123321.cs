using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services.Database
{
    public class RewardRuleIB123321
    {
        [Key]
        public int Id { get; set; }
        public int ActivityId { get; set; }

        [ForeignKey(nameof(ActivityId))]
        public ActivityIB123321? Activity { get; set; }
        public string RewardTitle { get; set; } = string.Empty;
        public int MaxDaysToComplete { get; set; }
        public int NumberOfPoints { get; set; }

    }
}
