using System;
using System.Collections.Generic;
using System.Text;

namespace Problem2
{
    /// <summary>
    /// Computer directory class used to build a computer using an instanced computer builder
    /// </summary>
    public class ComputerBuilderDirector
    {
        /// <summary>
        /// The builder used to build the computer
        /// </summary>
        private ComputerBuilder ComputerBuilder;

        /// <summary>
        /// Constructor
        /// </summary>
        /// <param name="computerBuilder">The builder to be directed</param>
        public ComputerBuilderDirector(ComputerBuilder computerBuilder)
        {
            ComputerBuilder = computerBuilder;
        }

        /// <summary>
        /// Method use to build a full computer
        /// </summary>
        public void ConstructComputer()
        {
            ComputerBuilder.AddHardDrive();
            ComputerBuilder.AddMotherboard();
            ComputerBuilder.AddMemory();
            ComputerBuilder.AddCpu();
            ComputerBuilder.AddGraphicsCard();
            ComputerBuilder.AddCase();
        }

        /// <summary>
        /// Returns the computer in the state held by the builder
        /// </summary>
        /// <returns>The directed computer</returns>
        public Computer GetComputer()
        {
            return ComputerBuilder.GetResult();
        }

    }
}
