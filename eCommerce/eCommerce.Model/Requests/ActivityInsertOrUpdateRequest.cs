using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Text;

namespace eCommerce.Model.Requests
{
    public class ActivityInsertOrUpdateRequest
    {
        public int UserId { get; set; }
        public int ActivityId { get; set; }
        public bool ChangeStatus { get; set; }
        public string Note { get; set; } = string.Empty;
    }
}
