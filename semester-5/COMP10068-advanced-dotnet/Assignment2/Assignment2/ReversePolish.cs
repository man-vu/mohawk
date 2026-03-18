using System;
using System.Collections.Generic;
using System.Linq;
using System.Linq.Expressions;

/**
 * I, Man Vu, student number 000801665, certify that all code submitted is my own work; that I have not copied it from any other source. I also certify that I have not allowed my work to be copied by others.
 */

namespace Assignment2
{
    public static class ReversePolish
    {
        static void Main(string[] args)
        {
            //string expression = "3 4 + 5 2 - *";
            string expression = "15 7 1 1 + - / 3 * 2 1 1 + + - 3 ^ 4 - 15 7 1 1 + - / ^ 2 +";

            bool valid = false;

            do
            {
                expression = Console.ReadLine();
                valid = ValidateExpression(expression);

                if (valid)
                {
                    object result = ConstructExpression(expression);

                    Console.Write($" = {result}");

                    break;
                }
                else
                {
                    Console.WriteLine("Invalid Expression! Please try again: ");
                }
            } while (!valid);
        }

        /// <summary>
        /// This methods validates the expression entered user. If user has entered an invalid expression, they will 
        /// be asked to enter it
        /// </summary>
        /// <param name="expression"></param>
        /// <returns></returns>
        private static bool ValidateExpression(string expression)
        {
            string[] splits = expression.Split(' ');

            Stack<string> stack = new Stack<string>();

            foreach (string token in splits)
            {
                if (token.All(char.IsDigit))
                {
                    stack.Push(token);
                }
                else if (token == "+" || token == "-" || token == "*" || token == "/" || token == "^")
                {
                    if (!stack.Any() || stack.Count == 1)
                    {
                        return false;
                    }

                    stack.Pop();
                }
                else
                {
                    return false;
                }
            }

            if (stack.Count == 1 && stack.Pop().All(char.IsDigit))
            {
                return true;
            }
            else
            {
                return false;
            }
        }

        /// <summary>
        /// This method re-write components of an expression tree and returns the final result of the expression
        /// </summary>
        /// <param name="expression"></param>
        /// <returns></returns>
        public static double ConstructExpression(string expression)
        {
            Stack<Expression> stack = new Stack<Expression>();

            ExpressionTree expressionTree = new ExpressionTree();

            //string expression = "15 7 1 1 + - / 3 * 2 1 1 + + - 3 ^ 4 -";
            string[] splits = expression.Split(' ');

            foreach (string exp in splits)
            {
                if (exp.All(char.IsDigit))
                {
                    double constant;
                    bool parse = double.TryParse(exp, out constant);

                    if (!parse)
                    {
                        break;
                    }
                    else
                    {
                        ConstantExpression constantExpression = Expression.Constant(constant);
                        stack.Push(constantExpression);
                    }
                }
                else
                {
                    Expression rightExpression = stack.Pop();
                    Expression leftExpression = stack.Pop();

                    if (exp.Equals("+"))
                    {
                        BinaryExpression binaryExpression = Expression.MakeBinary(ExpressionType.AddChecked, leftExpression, rightExpression);

                        stack.Push(binaryExpression);
                    }
                    else if (exp.Equals("-"))
                    {
                        BinaryExpression binaryExpression = Expression.MakeBinary(ExpressionType.SubtractChecked, leftExpression, rightExpression);

                        stack.Push(binaryExpression);
                    }
                    else if (exp.Equals("*"))
                    {
                        BinaryExpression binaryExpression = Expression.MakeBinary(ExpressionType.MultiplyChecked, leftExpression, rightExpression);

                        stack.Push(binaryExpression);
                    }
                    else if (exp.Equals("/"))
                    {
                        BinaryExpression binaryExpression = Expression.MakeBinary(ExpressionType.Divide, leftExpression, rightExpression);

                        stack.Push(binaryExpression);
                    }
                    else if (exp.Equals("^"))
                    {
                        BinaryExpression binaryExpression = Expression.MakeBinary(ExpressionType.Power, leftExpression, rightExpression);

                        stack.Push(binaryExpression);
                    }
                }
            }

            Expression finalExpression = stack.Pop();

            var finalResult = expressionTree.Visit(finalExpression);

            Console.WriteLine($"{finalExpression} = {finalResult}");

            return (double)((ConstantExpression)finalResult).Value;
        }
    }
}
