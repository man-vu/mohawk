using Microsoft.VisualStudio.TestTools.UnitTesting;
using Problem3;
using System;
using System.Collections.Generic;
using System.Threading;

namespace UnitTest
{
  [TestClass]
  public class UnitTestProblem3
  {
    /// <summary>
    /// Seed a MailRoom's MailPool with some flagged mail, then check the flagged mail Queue for the same number of flagged mail after dispatching.
    /// </summary>
    [TestMethod]
    public void TestDispatch()
    {
      //-- ARRANGE  --//
      MailRoom mailRoom = new MailRoom();         // MailRoom class being tested (with a public MailPool implementation).
      Queue<Mail> mailQueue = new Queue<Mail>();  // MailRoom class being tested (with a public WorkerPool implementation).

      const int MAIL_SEED_LIMIT = 10; // Total mail processed by mailRoom.
      const int FLAGGED_RATE = 5;     // Rate of flagged pieces of mail processed.
      const int DISPATCH_LIMIT = 53;  // Limit of mail to be dispatched from mailroom (MUST BE >= MAIl_SEED_LIMIT to assert correctly).
      const int DISPATCH_RATE =  1;   // Rate in milliseconds that mail is dispatched.

      // Calculate the number of flagged pieces of mail that being seeded into the mailRoom's MailPool.
      int seededFlaggedCount = (MAIL_SEED_LIMIT - (MAIL_SEED_LIMIT % FLAGGED_RATE)) / FLAGGED_RATE;

      // Create mail objects to initially seed the MailPool.
      for (int i = MAIL_SEED_LIMIT; i > 0; i--)
      {
        // Condition for a flagged piece of mail to be every <FLAGGED_RATE> pieces of mail.
        if (i % FLAGGED_RATE == 0)
        {
          Mail flaggedMail = new Mail($"SenderName{i}", $"SenderAddress{i}", $"ReceiverName{i}", $"ReceiverAddress{i}", i * 0.01, i * 0.001);
          flaggedMail.Flagged = true;
          mailQueue.Enqueue(flaggedMail);
        }
        else
          mailQueue.Enqueue(new Mail($"SenderName{i}", $"SenderAddress{i}", $"ReceiverName{i}", $"ReceiverAddress{i}", i * 0.01, i * 0.001));
      }

      //-- ACT --//
      for (int i = 0; i < MAIL_SEED_LIMIT; i++)  // Seed reusable mail for mailRoom's MailPool (manually without dispatcher).
        mailRoom.MailPool.AddReusable(mailQueue.Dequeue());

      System.Diagnostics.Debug.WriteLine($"Beginning to dispatch {DISPATCH_LIMIT} total pieces of mail with {MAIL_SEED_LIMIT} seeded pieces of mail and {seededFlaggedCount} expected as flagged\n");
      for (int i = 0; i < DISPATCH_LIMIT; i++)  // Begin dipatching mail every quarter second (beginning with seeded mail).
      {
        //Thread.Sleep(DISPATCH_RATE);
        System.Diagnostics.Debug.WriteLine($"Dispatching worker #{i}...");
        //mailRoom.DispatchMail();  // Single-threaded implementation is faster here because there is almost no delay for a worker processing mail in this implementation.
        mailRoom.DispatchWorker();  // Multi-threaded implementation may only be faster if processing methods are added to the Worker class that can delay finding a mailbox.
        System.Diagnostics.Debug.WriteLine($"Worker #{i} dispatched...\n");
      }

      //-- ASSERT --//
      Assert.AreEqual(seededFlaggedCount, mailRoom.MailPool.reviewQueue.Count);
    }
  }
}
