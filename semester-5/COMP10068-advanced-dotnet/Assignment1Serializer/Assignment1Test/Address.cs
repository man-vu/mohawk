using System;
using System.Collections.Generic;
using System.Text;
using System.Reflection;
using System.Xml.Serialization;
using Newtonsoft.Json;

/**
 * I, Man Vu, student number 000801665, certify that all code submitted is my own work; that I have not copied it from any other source. I also certify that I have not allowed my work to be copied by others.
 */

namespace Assignment1Test
{
    public class Address
    {
        [XmlAttribute(AttributeName = "AddressLine")]
        [JsonProperty]
        public string AddressLine { get; set; }
        [XmlAttribute(AttributeName = "City")]
        [JsonProperty]
        public string City { get; set; }
        [XmlAttribute]
        [JsonProperty]
        public string Country { get; set; }
        [XmlAttribute]
        [JsonProperty]
        public Guid EntityId { get; set; }
        [XmlAttribute]
        [JsonProperty]
        public string PostalCode { get; set; }
        [XmlAttribute]
        [JsonProperty]
        public string Province { get; set; }

        public Address()
        {
            
        }

        
        [JsonConstructor]
        public Address(string postalCode)
        {
            PostalCode = postalCode;
            EntityId = Guid.NewGuid();
        }
    }
}
