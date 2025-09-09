using System;
using System.Collections.Generic;
using System.Text;

namespace eCommerce.Model.SearchObjects
{
    public class UserActivitySearchObject : BaseSearchObject
    {
        public ActivityStatus? ActivityStatus { get; set; }
    }
}
