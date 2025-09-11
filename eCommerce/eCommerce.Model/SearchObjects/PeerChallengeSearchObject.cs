using System;
using System.Collections.Generic;
using System.Text;

namespace eCommerce.Model.SearchObjects
{
    public class PeerChallengeSearchObject : BaseSearchObject
    {
        public int? ChallengedId { get; set; }
        public PeerStatus? Status { get; set; }
    }
}
