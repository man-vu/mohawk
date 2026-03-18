using System;
using System.Collections.Generic;
using System.Text;

namespace Problem3
{
  /// <summary>
  /// Generic object pool singleton to be used for both independent Mail and independent Worker objects in this namespace.
  /// </summary>
  /// <typeparam name="T">Generic object to be pooled independently</typeparam>
  public class ObjectPool<T> where T : new()
  {
    private static Queue<T> _available;       // Objects available to be used from the object pool.
    private static Queue<T> _inUse;           // Objects currently in use from the object pool.
    private static ObjectPool<T> _objectPool; // Object pool instance.

    public ObjectPool()
    {
      _available = new Queue<T>();
      _inUse = new Queue<T>();  
      _objectPool = null;      
    }

    /* Code that is commented out can be used to control a limit of objects in the object pool (with additional validation required during acquisition and/or release). */
    //private static int objectLimit;
    //public int ObjectLimit
    //{
    //  get { return objectLimit; }
    //  set 
    //  {
    //    if (value < _available.Count + _inUse.Count)
    //      objectLimit = value;
    //    else
    //      Console.WriteLine("Cannot set new object limit to be less than objects already available and in use!");
    //  }
    //}

    /// <summary>
    /// Get the object pool singleton instance to access its public methods.
    /// </summary>
    /// <returns>Generically typed ObjectPool singleton instance</returns>
    public static ObjectPool<T> GetInstance()
    {
      if (_objectPool == null)
        _objectPool = new ObjectPool<T>();

      return _objectPool;
    }

    /// <summary>
    /// Acquire a pooled (reusable) object from a queue of objects in order of their release.
    /// </summary>
    /// <returns>Object from pool.</returns>
    public T AcquireReusable()
    {
      if (_available.Count != 0 /* && _inUse.Count < objectLimit */)
      {
        T obj = _available.Dequeue();
        _inUse.Enqueue(obj);
        return obj;
      }
      else
      {
        T obj = new T();
        _inUse.Enqueue(obj);
        return obj;
      }
      /* More generic else-return does not create new object based on possible type-specific acquisition conditions.
         A default generic return is commented out below and allows extra logic in a generic ObjectPool instance for
         type-specific acquisition conditions (such as for requesting mail). */
      //else {return default(T)};
    }

    /// <summary>
    /// Method used to release (dequeue) an independent object from available objects queue and enqueue it to independent objects in use.
    /// </summary>
    public void ReleaseReusable()
    {
      //if (_available.Count + _inUse.Count < objectLimit)
      //{
        _available.Enqueue(_inUse.Dequeue());
      //}
      //else
      //  Console.WriteLine("Object limit has been reached!");
    }

    /// <summary>
    /// Method used to add a new reusable object to the pool of available objects.
    /// </summary
    /// <param name="obj"></param>
    public void AddReusable(T obj)
    {
      _available.Enqueue(obj);
    }
  }
}
