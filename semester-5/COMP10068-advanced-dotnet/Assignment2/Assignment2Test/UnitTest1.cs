using Assignment2;
using Microsoft.VisualStudio.TestTools.UnitTesting;

/**
 * I, Man Vu, student number 000801665, certify that all code submitted is my own work; that I have not copied it from any other source. I also certify that I have not allowed my work to be copied by others.
 */

namespace Assignment2Test
{
    [TestClass]
    public class UnitTest1
    {
        [TestMethod]
        public void TestMethod1()
        {
            string expression = "3 4 + 5 2 - *";

            var result = ReversePolish.ConstructExpression(expression);

            Assert.AreEqual(21, result);
        }

        [TestMethod]
        public void TestMethod2()
        {
            string expression = "40 10 32 2 40 + - * /";

            var result = ReversePolish.ConstructExpression(expression);

            Assert.AreEqual(-0.4, result);
        }

        [TestMethod]
        public void TestMethod3()
        {
            string expression = "15 7 1 1 + - / 3 * 2 1 1 + + - 3 ^ 10 +";

            var result = ReversePolish.ConstructExpression(expression);

            Assert.AreEqual(135, result);
        }

        [TestMethod]
        public void TestMethod4()
        {
            string expression = "15 7 1 1 + - / 3 * 2 1 1 + + - 3 ^ 4 - 15 7 1 1 + - / * 2 +";

            var result = ReversePolish.ConstructExpression(expression);

            Assert.AreEqual(365, result);
        }
    }
}
