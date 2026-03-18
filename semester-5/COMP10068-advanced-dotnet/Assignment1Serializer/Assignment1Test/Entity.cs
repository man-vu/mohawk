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
    public class Entity
    {
        [XmlIgnore]
        [JsonProperty]
        public List<Address> Addresses { get; set; }
        [XmlAttribute]
        [JsonProperty]
        public Guid Id { get; set; }
        [XmlIgnore]
        [JsonProperty]
        public List<Identifier> Identifiers { get; set; }

        [JsonConstructor]
        public Entity()
        {
            Id = Guid.NewGuid();
        }

        public Entity(Guid id)
        {
            Addresses = new List<Address>();
            Identifiers = new List<Identifier>();
            Id = id;
        }
    }
}
