using System;
using System.Collections.Generic;
using System.Text;

namespace eCommerce.Model.Responses
{
    public class ChallengeResponse
    {
        public int Id { get; set; }
        public string Name { get; set; } = string.Empty;
        public int SuccessRule { get; set; }
        public ChallengeType Type { get; set; }
    }
}
