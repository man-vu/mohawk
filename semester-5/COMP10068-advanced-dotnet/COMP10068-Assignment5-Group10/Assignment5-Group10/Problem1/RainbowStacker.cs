using System;
using System.Collections.Generic;
using System.Text;

namespace Problem1
{
    /// <summary>
    /// A rainbow stacker toy for chilren
    /// </summary>
    public class RainbowStacker : ChildrensToy
    {
        /// <summary>
        /// Number of stacks the stacker has
        /// </summary>
        public int NumberOfStacks { get; set; }

        /// <summary>
        /// Whether or not the stacker is currently fully stacked
        /// </summary>
        public bool IsStacked { get; set; }

        /// <summary>
        /// The shape of the stacks
        /// </summary>
        public String ShapeOfStacks { get; set; }

        /// <summary>
        /// Constructor
        /// </summary>
        public RainbowStacker(double cost, String description, String name, String manufacturingCompany,
            int yearOfManufacture, int minimumAgeLimit, int maximumAgeLimit, bool isChokingHazard, double weight,
            int numberOfStacks, bool isStacked, String shapeOfStacks)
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
            NumberOfStacks = numberOfStacks;
            IsStacked = isStacked;
            ShapeOfStacks = shapeOfStacks;
        }

        /// <summary>
        /// Method used to add an item to the stack
        /// </summary>
        public void AddToStack()
        {
            
        }

        /// <summary>
        /// Method used to remove an item from the stack
        /// </summary>
        public void RemoveFromStack()
        {

        }
    }
}
