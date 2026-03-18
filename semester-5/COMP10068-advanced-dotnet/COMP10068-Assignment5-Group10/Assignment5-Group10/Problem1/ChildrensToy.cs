using System;

namespace Problem1
{
    /// <summary>
    /// Abstract childrens toy class. All childrens toys created must utilize these values.
    /// </summary>
    public abstract class ChildrensToy
    {
        /// <summary>
        /// The cost of the toy
        /// </summary>
        public double Cost { get; set; }

        /// <summary>
        /// A description of the toy
        /// </summary>
        public String Description { get; set; }

        /// <summary>
        /// The official name of the toy
        /// </summary>
        public String Name { get; set; }

        /// <summary>
        /// The company that manufactures the toy
        /// </summary>
        public String ManufacturingCompany { get; set; }

        /// <summary>
        /// The year the toy was manufactured
        /// </summary>
        public int YearOfManufacture { get; set; }

        /// <summary>
        /// The minimum age of a child that can use this toy
        /// </summary>
        public int MinimumAgeLimit { get; set; }

        /// <summary>
        /// The maximum age of a child that can use this toy
        /// </summary>
        public int MaximumAgeLimit { get; set; }

        /// <summary>
        /// If the toy contains parts that may be a choking hazard
        /// </summary>
        public bool IsChokingHazard { get; set; }

        /// <summary>
        /// The total weight of the toy in grams
        /// </summary>
        public double Weight { get; set; }
    }
}
