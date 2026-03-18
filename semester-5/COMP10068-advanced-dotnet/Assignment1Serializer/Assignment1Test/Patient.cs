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
    public class Patient: Person
    {
        // Additional property to serialize DateTimeOffset object properly
        [XmlElement("DateOfBirth")]
        public string DateOfBirthForXml
        {
            get { return DateOfBirth.ToString("O"); }
            set { DateOfBirth = DateTimeOffset.Parse(value); }
        }


        [XmlIgnore]
        [JsonProperty]
        public DateTimeOffset DateOfBirth { get; set; }

        [XmlAttribute]
        [JsonProperty]
        public string Gender { get; set; }

        public Patient()
        {

        }

        [JsonConstructor]
        public Patient(string gender, DateTimeOffset dateOfBirth)
        {
            Gender = gender;
            DateOfBirth = dateOfBirth;
        }
    }
}
