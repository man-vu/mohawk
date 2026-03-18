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
    public class Provider: Person
    {
        [XmlAttribute]
        [JsonProperty]
        public string Specialty { get; set; }

        public Provider()
        {
            
        }

        [JsonConstructor]
        public Provider(string specialty)
        {
            Specialty = specialty;
        }
    }
}
