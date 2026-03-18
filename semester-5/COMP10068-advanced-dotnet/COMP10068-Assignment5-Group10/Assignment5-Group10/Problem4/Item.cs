using System;
using System.Collections.Generic;
using System.Text;

namespace Problem4
{
    /// <summary>
    /// Provides information about an item
    /// </summary>
    public class Item
    {
        public string Name { get; set; }
        public string Winner { get; set; }
        public decimal WinnerBid { get; set; }
        public decimal CurrentBidPrice { get; set; }
        public DateTimeOffset YearOfCreation { get; set; }
        public int BidRemainingTimes = 5;

        /// <summary>
        /// Constructor for Item
        /// </summary>
        /// <param name="name"></param>
        /// <param name="currentBidPrice"></param>
        /// <param name="yearOfCreation"></param>
        public Item(string name, decimal currentBidPrice, DateTimeOffset yearOfCreation)
        {
            Name = name;
            CurrentBidPrice = currentBidPrice;
            YearOfCreation = yearOfCreation;
            Bids = new List<KeyValuePair<string, decimal>>();
        }

        public bool IsSold { get; set; }
        public List<KeyValuePair<string, decimal>> Bids { get; set; }

        /// <summary>
        /// Try to make a bid on the item 
        /// returns true if bid is successful
        /// returns false if bid is unsuccessful
        /// </summary>
        /// <param name="bidderName"></param>
        /// <param name="amount"></param>
        /// <param name="isHighestBid"></param>
        /// <param name="errorMessage"></param>
        /// <returns></returns>
        public bool TryBid(string bidderName, decimal amount, out bool isHighestBid, out string errorMessage)
        {
            isHighestBid = true;
            errorMessage = "";

            if (IsSold)
            {
                errorMessage = "Item has been sold";
                return false;
            }

            
            if (Bids.Count > 0)
            {
                foreach (KeyValuePair<string, decimal> keyValuePair in Bids)
                {
                    if (amount < keyValuePair.Value)
                    {
                        isHighestBid = false;
                    }
                }
            } 
            else if (amount > CurrentBidPrice) // Notify all the bidders if the bid is the first bid and is higher than the current bid price
            {
                isHighestBid = true;
            }


            Bids.Add(new KeyValuePair<string, decimal>(bidderName, amount));
            BidRemainingTimes -= 1;

            // Once the item is bid on 5 times, close the item and the highest bidder receives the item
            if (BidRemainingTimes == 0)
            {
                CloseItem();
            }

            return true;
        }

        /// <summary>
        /// Only close item when it is bid 5 times
        /// </summary>
        public void CloseItem()
        {
            decimal highestBid = 0.0M;
            string winnerName = "";
            // Find the highest bid 
            foreach (KeyValuePair<string, decimal> keyValuePair in Bids)
            {
                if (highestBid < keyValuePair.Value)
                {
                    highestBid = keyValuePair.Value;
                    winnerName = keyValuePair.Key;
                }
            }

            WinnerBid = highestBid;
            Winner = winnerName;
            IsSold = true;
        }
    }
}
