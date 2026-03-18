using System;
using System.Collections.Generic;

/// <summary>
/// An object pool design pattern implemented with singletons is selected for this problem because workers 
/// operate continuously and independently, and mail is requested continuously and independently to be disdpatched.
/// </summary>
namespace Problem3
{
  /// <summary>
  /// Class representing an object pool of Mail objects to support an object pool design pattern.
  /// This MailPool class is implemented with a singleton design pattern itself in the base ObjectPool class.
  /// </summary>
  public class MailPool : ObjectPool<Mail>
  {
    /// <summary>
    /// Default constructor.
    /// </summary>
    public MailPool() { }

    // Review queue needed for workers that identity mail marked as flagged.
    public readonly Queue<Mail> reviewQueue = new Queue<Mail>();
    //private static Queue<Mail> reviewQueue = new Queue<Mail>();

    /// <summary>
    /// Method that Enqueues mail in this MailPool's reviewQueue.
    /// </summary>
    /// <param name="mail">Mail to be enqueues in the review queue.</param>
    public void EnqueueReviewMail(Mail mail)
    {
      reviewQueue.Enqueue(mail);
    }
  }
}
