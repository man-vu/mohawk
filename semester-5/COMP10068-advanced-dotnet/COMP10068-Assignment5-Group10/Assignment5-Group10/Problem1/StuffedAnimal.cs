using System;
using System.Collections.Generic;
using System.Text;

namespace Problem1
{
    /// <summary>
    /// Stuffed animal class for children
    /// </summary>
    public class StuffedAnimal : ChildrensToy
    {
        /// <summary>
        /// The type of animal 
        /// </summary>
        public String TypeOfAnimal { get; set; }

        /// <summary>
        /// The type of filling used to fill this stuffed animal
        /// </summary>
        public String TypeOfFilling { get; set; }

        /// <summary>
        /// The amount of filling in this stuffed animal
        /// </summary>
        public double GramsOfFilling { get; set; }

        /// <summary>
        /// Constructor
        /// </summary>
        public StuffedAnimal(double cost, String description, String name, String manufacturingCompany,
            int yearOfManufacture, int minimumAgeLimit, int maximumAgeLimit, bool isChokingHazard, double weight, 
            string typeOfAnimal, string typeOfFilling, double gramsOfFilling)
        {

            // Parent properties
            Cost = cost;
            Description = description;
            Name = name;
            ManufacturingCompany = manufacturingCompany;
            YearOfManufacture = yearOfManufacture;
            MinimumAgeLimit = minimumAgeLimit;
            MaximumAgeLimit = maximumAgeLimit;
            IsChokingHazard = isChokingHazard;
            Weight = weight;

            // Class properties
            TypeOfAnimal = typeOfAnimal;
            TypeOfFilling = typeOfFilling;
            GramsOfFilling = gramsOfFilling;
        }

        /// <summary>
        /// Method used to snuggle the stuffed animal
        /// </summary>
        public void Snuggle()
        {

        }

        /// <summary>
        /// Method used to place the stuffed animal in the childs bed
        /// </summary>
        public void PlaceOnBed()
        {

        }

        /// <summary>
        /// Method used to remove the stuffed animal from the childs bed
        /// </summary>
        public void RemoveFromBed()
        {

        }
    }
}
