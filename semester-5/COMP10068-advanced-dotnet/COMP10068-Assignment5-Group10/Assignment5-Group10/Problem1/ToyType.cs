using System;
using System.Collections.Generic;
using System.Text;

namespace Problem1
{
    /// <summary>
    /// Toy type enum used to ensure safe requesting of toys. Guarantees the toy exists.
    /// </summary>
    public enum ToyType
    {
        Car, // A toy car
        Dollhouse, // A toy dollhouse
        RainbowStacker, // A toy rainbow stacker
        StuffedAnimal // A stuffed animal 'toy'
    }
}
