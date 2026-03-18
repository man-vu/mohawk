using System;
using System.Collections.Generic;
using System.Text;

namespace Problem3
{
  /// <summary>
  /// WorkerPool extends the generic ObjectPool object with a concrete type of Worker.
  /// </summary>
  public class WorkerPool : ObjectPool<Worker>
  {
    public WorkerPool() { }
    //public WorkerPool(int workerLimit) { base.ObjectLimit = workerLimit; }  // Can be used to set a static limit on workers when creating an operating WorkerPool.

    /// <summary>
    /// Method that is not needed for this problem, but can be used to add logic to a WorkerPool when it is empty.
    /// This also requires that the ObjectPool base class does not automatically create new objects when none are 
    /// available and returns null, i.e., returns default(T).
    /// </summary>
    /// <returns>Boolean representing if this WorkerPool is empty.</returns>
    //public bool IsEmpty()
    //{
    //  return base.AcquireReusable().Equals(null) ? true : false;
    //}
  }
}
