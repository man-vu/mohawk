using System;
using System.Collections.Generic;
using System.Text;

namespace Problem1
{
    /// <summary>
    /// A toy car for children
    /// </summary>
    public class Car : ChildrensToy
    {
        /// <summary>
        /// Number of wheels the car has
        /// </summary>
        public int NumberOfWheels { get; set; }

        /// <summary>
        /// Number of seats the car has
        /// </summary>
        public int NumberOfSeats { get; set; }

        /// <summary>
        /// Whether or not the car has a wing
        /// </summary>
        public bool HasWing { get; set; }

        /// <summary>
        /// Car constructor
        /// </summary>
        public Car(double cost, String description, String name, String manufacturingCompany,
            int yearOfManufacture, int minimumAgeLimit, int maximumAgeLimit, bool isChokingHazard, double weight, 
            int numberOfWheels, int numberOfSeats, bool hasWing)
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


            // Class Properties
            NumberOfWheels = numberOfWheels;
            NumberOfSeats = numberOfSeats;
            HasWing = hasWing;
        }

        /// <summary>
        /// Method that allows a child to drive the car
        /// </summary>
        public void Drive()
        {

        }

        /// <summary>
        ///  Method that allows a child to brake the car
        /// </summary>
        public void Brake()
        {

        }


    }
}
