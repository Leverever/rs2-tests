using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Text;

namespace eCommerce.Model.Responses
{
    public class FITPasosResponse
    {
        public int Id { get; set; }
        public DateTime IssuedAt { get; set; }
        public DateTime ValidUntil { get; set; }
        public bool IsActive { get; set; }
        public int UserId { get; set; }
        public UserResponse? User { get; set; }
    }
}
