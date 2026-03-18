using System;
using System.Collections.Generic;
using System.Text;

namespace Problem4
{
    /// <summary>
    /// This Auction is the Subject in the Observer pattern that allows user interaction and maintains states (items) and its dependants (bidders)
    /// </summary>
    public class Auction
    {
        public readonly List<Observer> Observers;
        public List<Item> Items;

        /// <summary>
        /// Constructor for Auction that initializes lists of observers and items
        /// </summary>
        public Auction()
        {
            Observers = new List<Observer>();
            Items = new List<Item>();
        }

        /// <summary>
        /// Register a bidder when they join the auction
        /// </summary>
        /// <param name="bidder"></param>
        public void RegisterBidder(Observer bidder)
        {
            Observers.Add(bidder);
        }

        /// <summary>
        /// Unregister a bidder after they have won an item
        /// </summary>
        /// <param name="bidder"></param>
        public void UnregisterBidder(Observer bidder)
        {
            Observers.Remove(bidder);
        }

        /// <summary>
        /// This method notifies all bidder based on a message provided
        /// </summary>
        /// <param name="item"></param>
        public void NotifyAll(string message)
        {
            foreach (var bidder in Observers)
            {
                bidder.Notify(message);
            }
        }

        /// <summary>
        /// This method notifies an individual observer based on a message provided
        /// </summary>
        /// <param name="observer"></param>
        /// <param name="message"></param>
        public void Notify(Observer observer, string message)
        {
            observer.Notify(message);
        }

        /// <summary>
        /// At the start of the auction, the auctioneer announces items for aunction.
        /// This method does the job
        /// </summary>
        public void AnnounceItemsForAuction()
        {
            string message = "";
            
            foreach (Item item in Items)
            {
                message += "Items for auction:\n";
                message += $"Item Name: {item.Name}, starting price: {item.CurrentBidPrice}, year of creation: {item.YearOfCreation}\n\n";
            }

            NotifyAll(message);
        }

        /// <summary>
        /// This method tries to bid on an item based off item name, bidder name and bid amount provided by user
        /// </summary>
        /// <param name="itemName"></param>
        /// <param name="bidderName"></param>
        /// <param name="amount"></param>
        /// <returns></returns>
        public bool Bid(string itemName, string bidderName, decimal amount) 
        {
            // Look for the item and bidder by item name or bidder name
            Item item = Items.Find(i => i.Name == itemName);
            Observer observer = Observers.Find(o => o.Name == bidderName);

            // If either of them is null, bidding is unsuccessful
            if (observer == null)
            {
                return false;
            }
            else if (item == null)
            {
                Notify(observer, "Item is not found.");
                return false;
            }

            Bidder bidder = (Bidder)observer;

            // Notify the bidder if they are bidding more than their maximum limit
            if (bidder.MaximumLimit < amount)
            {
                Notify(observer, $"Cannot bid higher than your maximum limit ({bidder.MaximumLimit})");
                return false;
            }

            bool result = item.TryBid(bidderName, amount, out bool isHighestBid, out string errorMessage);

            // Bidding is unsuccessful because the item has been closed
            if (result == false)
            {
                Notify(observer, errorMessage);
                return false;
            } 


            if (item.IsSold)
            {
                string message = $"{itemName} has been sold to {item.Winner} with a bid of ${item.WinnerBid}";
                NotifyAll(message);

                // the highest bidders receives the item and no longer receives any update from the auction
                Observer winner = Observers.Find(o => o.Name == item.Winner);
                UnregisterBidder(winner);
            }
            // If this bid is the highest, notify everyone of the bid
            else if (isHighestBid)
            {
                string message = $"{bidderName} has just placed the highest bid on the item {itemName} with ${amount}";
                NotifyAll(message);
            }

            return true;
        }
    }
}
