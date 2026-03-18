using System;
using System.Collections.Generic;
using System.Text;

namespace Problem2
{
    /// <summary>
    /// Case class used to build a case for a computer
    /// </summary>
    public class Case
    {
        /// <summary>
        /// The length of the case
        /// </summary>
        public double Length { get; set; }

        /// <summary>
        /// The width of the case
        /// </summary>
        public double Width { get; set; }

        /// <summary>
        /// The height of the case
        /// </summary>
        public double Height { get; set; }

        /// <summary>
        /// The number of fans in the case
        /// </summary>
        public int NumberOfFans { get; set; }

        /// <summary>
        ///  The number of vents in the case
        /// </summary>
        public int NumberOfVents { get; set; }

        /// <summary>
        /// Constructor
        /// </summary>
        public Case(double length, double width, double height, int numberOfFans, int numberOfVents)
        {
            // Check that all values are valid
            if ( !(length > 0 && width > 0 && height > 0 && numberOfFans > 0 && numberOfVents > 0) )
            {
                throw new ArgumentException("Invalid value provided for construction.");
            }

            // Assign properties
            Length = length;
            Width = width;
            Height = height;
            NumberOfFans = numberOfFans;
            NumberOfVents = numberOfVents;
        }
    }
}
