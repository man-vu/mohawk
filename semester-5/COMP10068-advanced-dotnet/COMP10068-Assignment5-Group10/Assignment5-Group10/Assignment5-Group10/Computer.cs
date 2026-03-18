using System;
using System.Collections.Generic;
using System.Text;

namespace Problem2
{
    /// <summary>
    /// Computer class that contains main components
    /// </summary>
    public class Computer
    {
        /// <summary>
        /// The hard drive in the computer
        /// </summary>
        public HardDrive HardDrive { get; set; }

        /// <summary>
        /// The motherboard in the computer
        /// </summary>
        public Motherboard Motherboard { get; set; }

        /// <summary>
        /// The processor in the computer
        /// </summary>
        public CPU CPU { get; set; }

        /// <summary>
        /// The memory in the computer
        /// </summary>
        public Memory Memory { get; set; }

        /// <summary>
        /// /// The graphcis card in the computer
        /// </summary>
        public GraphicsCard GraphicsCard { get; set; }

        /// <summary>
        /// /// The case in the computer
        /// </summary>
        public Case Case { get; set; }

    }
}
