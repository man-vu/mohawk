using Microsoft.VisualStudio.TestTools.UnitTesting;
using System;
using Problem1;

namespace UnitTest
{
  [TestClass]
  public class UnitTestProblem1
  {
    /// <summary>
    /// Testing that an instance of an abstract factory uses its abstract CreateChildrensToy() method correctly.
    /// </summary>
    [TestMethod]
    public void TestFactoryMethod()
    {
      // Arrange
      ToyForAgeToyFactory toyForAgeFactory = new ToyForAgeToyFactory(2);
      
      // Act
      ChildrensToy carForTwoYearOld = toyForAgeFactory.CreateChildrensToy(ToyType.Car);

      // Assert
      Assert.AreEqual(typeof(Car), carForTwoYearOld.GetType());
      Assert.AreEqual(carForTwoYearOld.MinimumAgeLimit, 0);
      Assert.AreEqual(carForTwoYearOld.MaximumAgeLimit, 3);
    }
  }
}
