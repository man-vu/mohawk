using System;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using Problem2;

namespace UnitTest
{
    [TestClass]
    public class UnitTestProblem2
    {
        /// <summary>
        /// Unit test for builder pattern in problem 2
        /// Creates a gaming computer utilizing the builder pattern
        /// </summary>
        [TestMethod]
        public void TestBudgetDirector()
        {
            // Arrange

            // Create a builder for a gaming computer 
            GamingComputerBuilder gamingComputerBuilder = new GamingComputerBuilder();

            // Create a director to utilize the builder
            ComputerBuilderDirector computerBuilderDirector = new ComputerBuilderDirector(gamingComputerBuilder);

            // Act

            // Construct the entire computer
            computerBuilderDirector.ConstructComputer();

            // Get the result of construction
            Computer computer = computerBuilderDirector.GetComputer();

            // Assert

            // Confirm a variety of properties to validate this is the proper gaming computer
            Assert.AreEqual(CPUManufacturer.AMD, computer.CPU.Manufacturer);
            Assert.AreEqual(FormFactor.MicroATX, computer.Motherboard.FormFactor);
            Assert.AreEqual(2666, computer.Memory.ReadSpeed);
            Assert.AreEqual(MemoryType.DDR4, computer.Memory.Type);
        }
    }
}
