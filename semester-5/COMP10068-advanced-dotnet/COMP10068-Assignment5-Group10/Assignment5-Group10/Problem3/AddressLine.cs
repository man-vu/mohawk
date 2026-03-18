using System;
using System.Collections.Generic;
using System.Text;

namespace Problem3
{
  /// <summary>
  /// Class representing the Name and Address of a sender or receiver included with a Mail object.
  /// </summary>
  public class AddressLine
  {
    /// <summary>
    /// Name of the person associated to this AddressLine.
    /// </summary>
    public string Name { get; set; }
    /// <summary>
    /// Address of this AddressLine.
    /// </summary>
    public string Address { get; set; }

    /// <summary>
    /// Overridden method required for any object.
    /// </summary>
    /// <returns></returns>
    public override string ToString()
    {
      return string.Format($"[Name: {Name}, Address: {Address}]");
    }
  }
}
