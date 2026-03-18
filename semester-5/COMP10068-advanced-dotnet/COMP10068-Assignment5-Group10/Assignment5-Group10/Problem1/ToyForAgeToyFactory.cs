using System;
using System.Collections.Generic;
using System.Text;

namespace Problem1
{
    /// <summary>
    /// Returns a toy that is appopriate for a given age
    /// </summary>
    public class ToyForAgeToyFactory : ChildrensToyFactory
    {
        // Target age of the child
        int Age;

        /// <summary>
        /// Constructor that sets age
        /// </summary>
        /// <param name="age"></param>
        public ToyForAgeToyFactory(int age)
        {
            Age = age;
        }

        /// <summary>
        /// Returns a toy that is appopriate for the age associated with this toy factory
        /// </summary>
        /// <param name="type">The type of toy to be received</param>
        /// <returns>A toy associated with the age stored in the factory</returns>
        public override ChildrensToy CreateChildrensToy(ToyType type)
        {
            // Find a toy that is appopriate for the childs age
            if (Age < 3)
            {
                // Create childrens toy type for ages below 3
                switch (type)
                {
                    case ToyType.Car:
                        // Return a car for a child that is 3 and under
                        return new Car(2.99, "A soft car that is safe for toddlers", "Baby Car", "Hot Wheels", 2004, 0, 3, false, 100, 4, 4, false);
                    case ToyType.Dollhouse:
                        // Return a dollhouse for a child that is 3 and under
                        return new Dollhouse(10.99, "A small toddler safe doll house ", "Barbie Yougster Home", "Barbie", 2002, 0, 3, false, 100, 2, 4, 1);
                    case ToyType.RainbowStacker:
                        // Return a rainbow stacker for a child that is 3 and under
                        return new RainbowStacker(4.99, "A circular rainbow stacker", "Vertical Stack for Babies", "Hasbro", 2005, 0, 3, false, 100, 3, true, "Circle");
                    case ToyType.StuffedAnimal:
                        // Return a stuffed animal for a child that is 3 and under
                        return new StuffedAnimal(1.99, "Toxic-Free", "Small Buddy", "Kritterz", 1999, 0, 3, false, 50, "Penguin", "Organic Cotton", 30);
                    default:
                        // Required exception as we do not want to return an unspecified toy
                        throw new ArgumentOutOfRangeException("Animal type does not exist. Please use the ToyType enum");
                }
            } else
            {
                // Create childrens toy for ages above 3
                switch (type)
                {
                    case ToyType.Car:
                        // Return a car for a child that is over 3
                        return new Car(9.99, "A race car", "Race Car", "Hot Wheels", 2000, 8, 99, true, 400, 4, 2, true);
                    case ToyType.Dollhouse:
                        // Return a dollhouse for a child that is over 3
                        return new Dollhouse(19.99, "A pink two story dollhouse", "Barbie Dollhouse", "Barbie", 2001, 5, 12, false, 700, 5, 10, 2);
                    case ToyType.RainbowStacker:
                        // Return a rainbow stacker for a child that is over 3
                        return new RainbowStacker(4.99, "A rainbow shaped and rainbow coloured stacker", "Colour Stacker", "Hasbro", 2005, 0, 6, false, 100, 4, true, "Rainbow");
                    case ToyType.StuffedAnimal:
                        // Return a stuffed animal for a child that is over 3
                        return new StuffedAnimal(4.99, "A stuffed bear", "Snuffles", "Beanie Baby", 1995, 4, 100, false, 50, "Bear", "Polyester", 90);
                    default:
                        // Required exception as we do not want to return an unspecified toy
                        throw new ArgumentOutOfRangeException("Animal type does not exist. Please use the ToyType enum");
                }
            }
        }
    }
}
