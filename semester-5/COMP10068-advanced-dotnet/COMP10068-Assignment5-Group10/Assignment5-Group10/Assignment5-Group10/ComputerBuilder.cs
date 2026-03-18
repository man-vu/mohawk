using System;
using System.Collections.Generic;
using System.Text;

namespace Problem2
{
    /// <summary>
    /// Interface used for classes that require the functionality to build a computer
    /// </summary>
    public interface ComputerBuilder
    {
        /// <summary>
        /// Adds a hard drive to the computer
        /// </summary>
        void AddHardDrive();

        /// <summary>
        /// Adds a hard drive to the computer
        /// </summary>
        void AddMotherboard();

        /// <summary>
        /// Adds a motherboard drive to the computer
        /// </summary>
        void AddCpu();

        /// <summary>
        /// Adds a cpu drive to the computer
        /// </summary>
        void AddMemory();

        /// <summary>
        /// Adds a hard drive to the computer
        /// </summary>
        void AddGraphicsCard();

        /// <summary>
        /// Adds a graphics card drive to the computer
        /// </summary>
        void AddCase();

        /// <summary>
        /// Retun the computer itself
        /// </summary>
        /// <returns>The computer</returns>
        Computer GetResult();

    }
}
