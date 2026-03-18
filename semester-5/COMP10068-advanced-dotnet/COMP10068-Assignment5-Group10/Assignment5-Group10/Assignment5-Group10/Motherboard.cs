using System;
using System.Collections.Generic;
using System.Text;

namespace Problem2
{
    /// <summary>
    /// Class for a motherboard that goes into a computer
    /// </summary>
    public class Motherboard
    {
        /// <summary>
        /// The number of memory slots in the motherboard
        /// </summary>
        public int NumMemorySlots { get; set; }

        /// <summary>
        /// The total power consumption of the motherboard
        /// </summary>
        public int PowerConsumption { get; set; }

        /// <summary>
        /// Number of available PCI slots in the motherboard
        /// </summary>
        public int NumPCISlots { get; set; }

        /// <summary>
        /// The form factor of the motherboard
        /// </summary>
        public FormFactor FormFactor { get; set; }

        /// <summary>
        /// The number of hard drive slots on the motherboard
        /// </summary>
        public int HardDriveLimit { get; set; }

        /// <summary>
        /// The CPU on the motherboard
        /// </summary>
        public CPU CPU { get; set; }

        /// <summary>
        /// The memory on the motherboard
        /// </summary>
        public Memory Memory{ get; set; }

        /// <summary>
        /// The graphics card on the motherboard
        /// </summary>
        public GraphicsCard GraphicsCard { get; set; }

        /// <summary>
        /// Constructor
        /// </summary>
        public Motherboard(int numMemorySlots, int powerConsumption, int numPCISlots, FormFactor formFactor, int hardDriveLimit, CPU cPU, Memory memory, GraphicsCard graphicsCard)
        {
            // Ensure all properties are valid
            if ( !(numMemorySlots > 0 && powerConsumption > 0 && numPCISlots > 0) )
            {
                throw new ArgumentException("Invalid value provided for construction.");
            }

            // Assign properties
            NumMemorySlots = numMemorySlots;
            PowerConsumption = powerConsumption;
            NumPCISlots = numPCISlots;
            FormFactor = formFactor;
            HardDriveLimit = hardDriveLimit;
            CPU = cPU;
            Memory = memory;
            GraphicsCard = graphicsCard;
        }
    }

    // All valid form factors for a motherboard
    public enum FormFactor
    {
        StandardATX,
        MicroATX,
        MiniITX
    }
}
