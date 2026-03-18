using System;
using System.Collections.Generic;
using System.Text;
using System.Threading;

namespace Problem3
{
  /// <summary>
  /// Class representing a mailroom with independently operating object pools for Workers and Mail, and a method for 
  /// dispatching available mail with available workers. No specific logic is added for which workers or which mail except
  /// that the vfirst available piece of mail is dispatched to the first available worker using queues.
  /// </summary>
  public class MailRoom
  {
    //private static MailPool mailPool;
    //private static WorkerPool workerPool;
    
    /// <summary>
    /// ObjectPool singleton of type Mail.
    /// </summary>
    public MailPool MailPool { get; set; }

    /// <summary>
    /// ObjectPool singleton of type Worker.
    /// </summary>
    public WorkerPool WorkerPool { get; set; }

    /// <summary>
    /// Default constructor initializes a new MailPool and WorkerPool that operate independently in this MailRoom.
    /// </summary>
    public MailRoom ()
    {
      //mailPool = new MailPool();
      //workerPool = new WorkerPool();
      MailPool = new MailPool();
      WorkerPool = new WorkerPool();
    }

    /// <summary>
    /// Method needed to use multithreading and dispatch a Worker in a new thread for each piece of Mail being processed.
    /// In other words, a Worker must be acquired and released from the WorkerPool each time the DispacthMail method is called 
    /// and this method allows this to execute in another thread so that more than one worker can deliver Mail from the MailPool
    /// simultaneously - each in their own Thread. Number of active threads corresponds to number of Worker/Mail pairs processing.
    /// </summary>
    public void DispatchWorker()
    {
      Thread workerProcessingThread = new Thread(DispatchMail);
      workerProcessingThread.Start();
    }

    /// <summary>
    /// Method used to dispatch mail from the queue of Mail being returned to this MailPool singleton following continuous Requests.
    /// </summary>
    public void DispatchMail()
    {
      //Mail nextMail = mailPool.AcquireReusable();
      Mail nextMail = MailPool.AcquireReusable();
      Worker appropriateWorker;

      /* The following commented out logic can be used for additional conditions to 
       * request mail to this MailRoom or add Workers to the WorkerPool when it is empty */
      //if ( nextMail == null)
      //{
      //  RequestMail();
      //  nextMail = mailPool.AddReusable(new Mail());
      //}
        
      //if (workerPool.IsEmpty())
      //{
      //  workerPool.AddReusable(new Worker());
      //  appropriateWorker = workerPool.AcquireReusable();
      //}
      //else
      //{
        //appropriateWorker = workerPool.AcquireReusable();  
        appropriateWorker = WorkerPool.AcquireReusable();  // New independent worker to dispatch mail to approriately.
        AddressLine mailBox = appropriateWorker.DetermineMailbox(nextMail); // Mailbox represented by AddressLine.
      //}


      // Determine if mail is flagged and if so place it in reviewQueue.
      if (appropriateWorker.CheckForFlagged(nextMail))
        MailPool.EnqueueReviewMail(nextMail);
        //mailPool.EnqueueReviewMail(nextMail);

      // Release a worker after dispatching algorithm is complete for a single piece of mail (assume no delay).
      //workerPool.ReleaseReusable();
      WorkerPool.ReleaseReusable();
    }

    /// <summary>
    /// This method is not used here, but can be useful if the logic for the generic ObjectPool is changed to
    /// return default(T), i.e., null whenever there are no longer any available objects. This can be modified 
    /// and used within the DispatchMail method for such contingencies. The mailPool and workerPool need to be 
    /// made static for this to work correctly (and can be made private).
    /// </summary>
    //private static void RequestMail()
    //{
    //  /* Add code here for retrieving mail. */
    //  Mail newMail = new Mail();

    //  // Add mail to this MailRoom's MailPool.
    //  mailPool.AddReusable(newMail);
    //}
  }
}
