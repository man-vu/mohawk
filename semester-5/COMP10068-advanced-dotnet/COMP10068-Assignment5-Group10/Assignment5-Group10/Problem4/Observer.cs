using System;
using System.Collections.Generic;
using System.Text;

namespace Problem4
{
    /// <summary>
    /// abstract class for Observer that provides abstract methods to be implemented by
    /// derived classes
    /// </summary>
    public abstract class Observer
    {
        /// <summary>
        /// Constructor for Observer abstract class 
        /// </summary>
        /// <param name="name"></param>
        protected Observer(string name)
        {
            Name = name;
            NotifiedTimes = 0;
        }

        public int NotifiedTimes { get; set; }
        public string Name { get; set; }
        public abstract void Notify(string message);
    }
}
