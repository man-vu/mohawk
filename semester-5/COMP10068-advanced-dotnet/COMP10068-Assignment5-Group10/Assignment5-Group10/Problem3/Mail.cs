using System;
using System.Collections.Generic;
using System.Text;

namespace Problem3
{
  /// <summary>
  /// Mail object to be reused in an object pool for workers to process independently.
  /// </summary>
  public class Mail
  {
    /// <summary>
    /// Default constructor marks mail as not flagged by default.
    /// </summary>
    public Mail() { Flagged = false; }
    /// <summary>
    /// Courtesy constructor overloaded to fully construct all porperties of a new Mail object.
    /// </summary>
    /// <param name="senderName">Name of the sender.</param>
    /// <param name="senderAdress">Address of the sender.</param>
    /// <param name="receiverName">Name of the receiver.</param>
    /// <param name="receiverAddress">Address of the receiver.</param>
    /// <param name="postage">Cost of postage.</param>
    /// <param name="weight">Mail weight.</param>
    public Mail(string senderName, string senderAdress, string receiverName, string receiverAddress, double postage, double weight)
    {
      Sender = new AddressLine() { Name = senderName, Address = senderAdress };
      Receiver = new AddressLine() { Name = receiverName, Address = receiverAddress };
      Postage = postage;
      Weight = weight;
      Flagged = false;
    }
    /// <summary>
    /// Sender's address line of this Mail.
    /// </summary>
    public AddressLine Sender { get; set; }
    /// <summary>
    /// Receiver's address line of this Mail.
    /// </summary>
    public AddressLine Receiver { get; set; }
    /// <summary>
    /// Cost of postage for this Mail.
    /// </summary>
    public double Postage { get; set; }
    /// <summary>
    /// Weight of this Mail.
    /// </summary>
    public double Weight { get; set; }
    /// <summary>
    /// Mail can be marked as flagged (false by default).
    /// </summary>
    public bool Flagged { get; set; }

    /// <summary>
    /// Overridden method required for any object.
    /// </summary>
    /// <returns></returns>
    public override string ToString()
    {
      return string.Format($"[Sender: {Sender}, Address: {Receiver}, Postage: {Postage}, Weight: {Weight}, Flagged: {Flagged}]");
    }
  }
}
