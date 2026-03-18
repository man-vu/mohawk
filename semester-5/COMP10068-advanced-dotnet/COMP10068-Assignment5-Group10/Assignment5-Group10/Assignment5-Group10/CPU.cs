using System;
using System.Collections.Generic;
using System.Text;

namespace Problem2
{
    /// <summary>
    /// Class used to create a cpu for a computer
    /// </summary>
    public class CPU
    {
        /// <summary>
        /// Speed of the processor
        /// </summary>
        public double Speed { get; set; }

        /// <summary>
        /// Manufacturer of the processor
        /// </summary>
        public CPUManufacturer Manufacturer { get; set; }

        /// <summary>
        /// Socket type of the processor
        /// </summary>
        public String SocketType { get; set; }

        /// <summary>
        /// Amount of cache memory in the processor
        /// </summary>
        public int CacheSize { get; set; }

        /// <summary>
        /// Number of cores in the processor
        /// </summary>
        public int NumberOfCores { get; set; }

        /// <summary>
        /// Constructor
        /// </summary>
        public CPU(double speed, CPUManufacturer manufacturer, string socketType, int cacheSize, int numberOfCores)
        {
            // Ensure all properties are valid
            if ( !(speed > 0 && cacheSize > 0 && numberOfCores > 0) )
            {
                throw new ArgumentException("Invalid value supplied for construction");
            }

            // Assign properties
            Speed = speed;
            Manufacturer = manufacturer;
            SocketType = socketType;
            CacheSize = cacheSize;
            NumberOfCores = numberOfCores;
        }
    }


    // Enum used to store all valid CPU manufacturers
    public enum CPUManufacturer
    {
        Intel,
        AMD
    }
}
