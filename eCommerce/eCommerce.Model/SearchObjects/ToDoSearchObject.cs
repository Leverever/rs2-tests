using System;
using System.Collections.Generic;
using System.Text;

namespace eCommerce.Model.SearchObjects
{
    public class ToDoSearchObject : BaseSearchObject
    {
        public int? UserId { get; set; }
        public DateTime? ValidUntil { get; set; }
        public ToDoStatus? Status { get; set; }
    }
}
