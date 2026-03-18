using System;
using System.Collections.Generic;
using System.Text;

namespace Problem2
{
    /// <summary>
    /// Graphics card for a computer
    /// </summary>
    public class GraphicsCard
    {
        /// <summary>
        /// Number of fans in the graphics card
        /// </summary>
        public int FanCount { get; set; }

        /// <summary>
        /// Speed of the graphics card
        /// </summary>
        public double Speed { get; set; }

        /// <summary>
        /// Memory in the graphics card
        /// </summary>
        public int VideoMemory { get; set; }

        /// <summary>
        /// The amont of CUDA cores in the graphics card
        /// </summary>
        public int NumberOfCUDACores { get; set; }

        /// <summary>
        /// Constructor
        /// </summary>
        public GraphicsCard(int fanCount, double speed, int videoMemory, int numberOfCUDACores)
        {
            // Ensure all property values are valid
            if ( !(fanCount > 0 && speed > 0 && videoMemory > 0 && numberOfCUDACores > 0) )
            {
                throw new ArgumentException("Invalid value provided for construction.");
            }

            // Assign properties
            FanCount = fanCount;
            Speed = speed;
            VideoMemory = videoMemory;
            NumberOfCUDACores = numberOfCUDACores;
        }
    }
}
