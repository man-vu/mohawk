using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Text;
using System.Xml.Serialization;

/**
 * I, Man Vu, student number 000801665, certify that all code submitted is my own work; that I have not copied it from any other source. I also certify that I have not allowed my work to be copied by others.
 */

namespace Assignment1Test
{
    public class Identifier
    {
        [XmlAttribute]
        [JsonProperty]
        public string Authority { get; set; }
        [XmlAttribute]
        [JsonProperty]
        public Guid EntityId { get; set; }
        [XmlAttribute]
        [JsonProperty]
        public string Value { get; set; }

        public Identifier()
        {

        }

        [JsonConstructor]
        public Identifier(string authority, string value)
        {
            Authority = authority;
            Value = value;
            EntityId = Guid.NewGuid();
        }
    }
}
