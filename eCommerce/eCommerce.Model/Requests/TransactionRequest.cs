using eCommerce.Model.Responses;
using System;
using System.Collections.Generic;
using System.Text;

namespace eCommerce.Model.Requests
{
    public class TransactionRequest
    {
        public int UserId { get; set; }
        public int CategoryId { get; set; }
        public float Amount { get; set; }
        public string Description { get; set; } = string.Empty;
        public DateTime CreatedAt { get; set; }
        public TransactionStatus Status { get; set; }
    }
}
