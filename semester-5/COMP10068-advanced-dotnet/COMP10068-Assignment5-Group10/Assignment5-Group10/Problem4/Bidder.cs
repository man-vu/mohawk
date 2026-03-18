using System;
using System.Collections.Generic;
using System.Text;

namespace Problem4
{
    /// <summary>
    /// a derived class of observer that provides basic information about a bidder like Name and Maximum Limit
    /// </summary>
    public class Bidder : Observer
    {
        /// <summary>
        /// Constructor for bidder
        /// </summary>
        /// <param name="name"></param>
        /// <param name="maxLimit"></param>
        public Bidder(string name, decimal maxLimit) : base(name)
        {
            Name = name;
            MaximumLimit = maxLimit;
        }

        public decimal MaximumLimit { get; set; }

        /// <summary>
        /// Notifies the bidder
        /// </summary>
        /// <param name="message"></param>
        public override void Notify(string message)
        {
            NotifiedTimes += 1;
            Console.WriteLine($"Notified {Name}: {message}");
        }
    }
}
