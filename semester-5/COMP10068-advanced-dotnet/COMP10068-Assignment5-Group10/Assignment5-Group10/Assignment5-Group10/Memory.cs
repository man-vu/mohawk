using System;
using System.Collections.Generic;
using System.Text;

namespace Problem2
{
    /// <summary>
    /// Class for the memory that goes into a computer
    /// </summary>
    public class Memory
    {
        /// <summary>
        /// Read speed of the memory
        /// </summary>
        public double ReadSpeed { get; set; }

        /// <summary>
        /// Write speed of the memory
        /// </summary>
        public double WriteSpeed { get; set; }

        /// <summary>
        /// The type of memory
        /// </summary>
        public MemoryType Type{ get; set; }

        /// <summary>
        /// The size of the memory
        /// </summary>
        public int AmountInGb { get; set; }

        /// <summary>
        /// Constructor
        /// </summary>
        public Memory(double readSpeed, double writeSpeed, MemoryType type, int amountInGb)
        {
            // Ensure all properties are valid
            if ( !(amountInGb > 0 && type > 0 && readSpeed > 0 && writeSpeed > 0) )
            {
                throw new ArgumentException("Invalid value provided for construction.");
            }

            // Assign properties
            ReadSpeed = readSpeed;
            WriteSpeed = writeSpeed;
            Type = type;
            AmountInGb = amountInGb;
        }
    }

    /// <summary>
    /// All valid memory types
    /// </summary>
    public enum MemoryType {
        DDR1,
        DDR2,
        DDR3,
        DDR4
    }
}
