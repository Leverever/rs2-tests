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
    public class UserActivityIB123321
    {
        [Key]
        public int Id { get; set; }
        public int UserId { get; set; }

        [ForeignKey(nameof(UserId))]
        public User? User { get; set; }
        public int ActivityId { get; set; }

        [ForeignKey(nameof(ActivityId))]
        public ActivityIB123321? Activity { get; set; }
        public DateTime DateAssigned { get; set; }
        public ActivityStatus Status { get; set; }
        public string Note { get; set; } = string.Empty;
        public DateTime? CompletedAt { get; set; }
        public string RewardTitle { get; set; } = string.Empty;
        public DateTime? RewardedAt { get; set; }
        public int NumberOfPoints { get; set; }
    }
}
