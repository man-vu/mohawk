using System;
using System.Collections.Generic;
using System.Text;

namespace Problem1
{
    /// <summary>
    /// A dollhouse for a child
    /// </summary>
    public class Dollhouse : ChildrensToy
    {
        /// <summary>
        /// Number of rooms in the dollhouse
        /// </summary>
        public int NumberOfRooms { get; set; }

        /// <summary>
        /// Number of windows the doll house has
        /// </summary>
        public int NumberOfWindows { get; set; }

        /// <summary>
        /// Number of floors the doll house has
        /// </summary>
        public int NumberOfFloors { get; set; }

        /// <summary>
        /// Doll house constructor
        /// </summary>
        public Dollhouse(double cost, String description, String name, String manufacturingCompany,
            int yearOfManufacture, int minimumAgeLimit, int maximumAgeLimit, bool isChokingHazard, double weight, 
            int numberOfRooms, int numberOfWindows, int numberOfFloors)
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
            NumberOfRooms = numberOfRooms;
            NumberOfWindows = numberOfWindows;
            NumberOfFloors = numberOfFloors;
        }

        /// <summary>
        /// Method used to open the dollhouse from travel mode
        /// </summary>
        public void OpenDollHouse()
        {

        }

        /// <summary>
        /// Method used to close the dollhouse to travel mode
        /// </summary>
        public void CloseDollHouse()
        {

        }

        /// <summary>
        /// Method used to add a doll to the dollhouse
        /// </summary>
        public void AddDoll()
        {

        }

        /// <summary>
        /// Method used to remove a doll from the dollhouse
        /// </summary>
        public void RemoveDoll()
        {

        }
    }
}
