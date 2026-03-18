using System;
using System.Collections.Generic;
using System.Text;

namespace Problem3
{
  /// <summary>
  /// Class representing a worker who receives Mail from a dispatcher in the mailroom and eventually returns to the mailroom.
  /// </summary>
  public class Worker
  {
    public Worker() { }

    /// <summary>
    /// Method used to determine the mailbox of the receiver for the mail provided.
    /// </summary>
    /// <returns>AddressLine of mail.</returns>
    public AddressLine DetermineMailbox(Mail mail)
    {
      return mail.Receiver;
    }

    /// <summary>
    /// Method used to determin if the current mail is flagged for enqueuing in MailPool singleton's reviewQueue.
    /// </summary>
    /// <returns>Boolean representing the mail being marked as flagged or not.</returns>
    public bool CheckForFlagged(Mail mail)
    {
      return mail.Flagged;
    }
  }
}
