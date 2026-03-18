using System;
using System.Collections.Generic;
using System.Text;

namespace Problem1
{
    /// <summary>
    /// Abstract toy factory class that is used to create toy factories that return toys of a requested type
    /// </summary>
    public abstract class ChildrensToyFactory
    {
        /// <summary>
        /// Method used to create a toy of a specified type by the factory class
        /// </summary>
        /// <param name="type">The requested toy type</param>
        /// <returns>The constructed toy</returns>
        public abstract ChildrensToy CreateChildrensToy(ToyType type);
    }
}
