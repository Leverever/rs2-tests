using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Text;

namespace eCommerce.Model.Responses
{
    public class TransactionResponse
    {
        public int Id { get; set; }
        public int UserId { get; set; }
        public UserResponse? User { get; set; }
        public int CategoryId { get; set; }
        public TransactionCategoryResponse? Category { get; set; }
        public float Amount { get; set; }
        public DateTime CreatedAt { get; set; }
        public string Description { get; set; } = string.Empty;
        public TransactionStatus Status { get; set; }

    }
}
