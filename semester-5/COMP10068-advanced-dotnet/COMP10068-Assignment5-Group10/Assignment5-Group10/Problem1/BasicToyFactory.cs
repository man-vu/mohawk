using System;
using System.Collections.Generic;
using System.Text;

namespace Problem1
{
    /// <summary>
    /// Showcases a basic toy factory that returns a toy of a specified type and abstracts out the construction process
    /// For a more specific factory case please look at the ToyForAgeToyFactory
    /// </summary>
    class BasicToyFactory : ChildrensToyFactory
    {
        /// <summary>
        /// Returns a toy of the requested type
        /// </summary>
        /// <param name="type">The toy type</param>
        /// <returns>A generic toy of the requested type</returns>
        public override ChildrensToy CreateChildrensToy(ToyType type)
        {
            switch(type)
            {
                case ToyType.Car:
                    // Return a generic car of our own implementation
                    return new Car(9.99, "A race car", "Race Car", "Hot Wheels", 2000, 8, 99, true, 400, 4, 2, true);
                case ToyType.Dollhouse:
                    // Return a generic dollhouse of our own implementation
                    return new Dollhouse(19.99, "A pink two story dollhouse", "Barbie Dollhouse", "Barbie", 2001, 5, 12, false, 700, 5, 10, 2);
                case ToyType.RainbowStacker:
                    // Return a generic rainbow stacker of our own implementation
                    return new RainbowStacker(4.99, "A rainbow shaped and rainbow coloured stacker", "Colour Stacker", "Hasbro", 2005, 0, 6, false, 100, 4, true, "Rainbow");
                case ToyType.StuffedAnimal:
                    // Return a generic stuffed animal of our own implementation
                    return new StuffedAnimal(4.99, "A stuffed bear", "Snuffles", "Beanie Baby", 1995, 4, 100, false, 50, "Bear", "Polyester", 90);
                default:
                    // Required exception as we do not want to return an unspecified toy
                    throw new ArgumentOutOfRangeException("Animal type does not exist. Please use the ToyType enum");
            }
            
        }
    }
}
