using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Text;

namespace eCommerce.Model.Requests
{
    public class FITPasosRequest
    {
        public DateTime ValidUntil { get; set; }
        public bool IsActive { get; set; }
        public int UserId { get; set; }
    }
}
