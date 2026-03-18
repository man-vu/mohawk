using System;

namespace Problem2
{
    /// <summary>
    /// Hard drive used in a computer
    /// </summary>
    public class HardDrive
    {
        /// <summary>
        /// The capacity of the hard drive
        /// </summary>
        public int Capacity { get; set; }

        /// <summary>
        /// The type of hard drive
        /// </summary>
        public HardDriveType Type { get; set; }

        /// <summary>
        /// The read speed of the hard drive
        /// </summary>
        public double ReadSpeed { get; set; }

        /// <summary>
        /// The write speed of the hard drive
        /// </summary>
        public double WriteSpeed { get; set; }

        /// <summary>
        /// Constructor
        /// </summary>
        public HardDrive(int capacity, HardDriveType type, double readSpeed, double writeSpeed)
        {

            // Ensure all properties are valid
            if ( !(capacity > 0 && type > 0 && readSpeed > 0 && writeSpeed > 0) )
            {
                throw new ArgumentException("Invalid value provided for construction.");
            }

            // Assign properties
            Capacity = capacity;
            Type = type;
            ReadSpeed = readSpeed;
            WriteSpeed = writeSpeed;
        }
    }

    public enum HardDriveType
    {
        HDD,
        SSD
    }
}

