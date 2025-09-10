using eCommerce.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services.Database
{
    public class TransakcijaLog25062025
    {
        public int Id { get; set; }
        public TransactionStatus OldStatus { get; set; }
        public TransactionStatus NewStatus { get; set; }
        public DateTime ChangedAt { get; set; }
        public string UserChanged { get; set; } = string.Empty;
        public int UserChangedId { get; set; }
    }
}
