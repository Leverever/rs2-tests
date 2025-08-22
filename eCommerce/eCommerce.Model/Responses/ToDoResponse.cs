using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Text;

namespace eCommerce.Model.Responses
{
    public class ToDoResponse
    {
        public int Id { get; set; }
        public string Title { get; set; } = string.Empty;
        public string Description { get; set; } = string.Empty;
        public DateTime RealizationDate { get; set; }
        public int UserId { get; set; }
        public UserResponse User { get; set; }
        public ToDoStatus Status { get; set; }
    }
}
