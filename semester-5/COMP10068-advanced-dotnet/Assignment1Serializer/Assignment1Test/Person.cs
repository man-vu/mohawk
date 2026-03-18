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
    public class Person
    {
        [XmlAttribute]
        [JsonProperty]
        public string FirstName { get; set; }
        [XmlAttribute]
        [JsonProperty]
        public string LastName { get; set; }
        [XmlAttribute]
        [JsonProperty]
        public string MiddleName { get; set; }

        public Person()
        {

        }

        [JsonConstructor]
        public Person(string firstName, string lastName)
        {
            FirstName = firstName;
            LastName = lastName;
        }
    }
}
