using Microsoft.VisualStudio.TestTools.UnitTesting;
using Problem4;
using System;
using System.Collections.Generic;

namespace UnitTest
{
    [TestClass]
    public class UnitTestProblem4
    {
        /// <summary>
        /// This test method verifies the number of times each bidder gets notified and the
        /// number of bidders still remaining in the auction after an item has been sold
        /// </summary>
        [TestMethod]
        public void BiddersBidOnOneItem_VerifyNotifiedTimesOfEachBidder()
        {
            // Arrange
            Auction auction = new Auction();
            List<Bidder> bidders = new List<Bidder>()
            {
                  new Bidder("Test1", 500.0M),
                  new Bidder("Test2", 450.0M),
                  new Bidder("Test3", 600.0M),
            };

            List<Item> items = new List<Item>()
            {
                  new Item("Test1", 440.0M, DateTimeOffset.Now.AddDays(-1)),
            };

            foreach (Bidder bidder in bidders)
            {
                auction.RegisterBidder(bidder);
            }
            auction.Items = items;

            // Act
            int observersAfterAttached = auction.Observers.Count;
            auction.AnnounceItemsForAuction();
            auction.Bid(items[0].Name, bidders[0].Name, 400);
            auction.Bid(items[0].Name, bidders[1].Name, 470);
            auction.Bid(items[0].Name, bidders[2].Name, 470);
            auction.Bid(items[0].Name, bidders[0].Name, 490);
            auction.Bid(items[0].Name, bidders[1].Name, 520);
            auction.Bid(items[0].Name, bidders[0].Name, 495);
            auction.Bid(items[0].Name, bidders[2].Name, 550);

            int observersAfterFirstItemIsSoldObservers = auction.Observers.Count;
            int bidder0NotifiedTimes = bidders[0].NotifiedTimes;
            int bidder1NotifiedTimes = bidders[1].NotifiedTimes;
            int bidder2NotifiedTimes = bidders[2].NotifiedTimes;
            string item0Winner = items[0].Winner;


            // Assert
            Assert.AreEqual(3, observersAfterAttached);
            Assert.AreEqual(2, observersAfterFirstItemIsSoldObservers);
            Assert.AreEqual(6, bidder0NotifiedTimes);
            Assert.AreEqual(8, bidder1NotifiedTimes);
            Assert.AreEqual(6, bidder2NotifiedTimes);
            Assert.AreEqual(bidders[2].Name, item0Winner);
        }
    }
}
