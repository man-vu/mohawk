using System.Linq.Expressions;
using System.Text;

/**
 * I, Man Vu, student number 000801665, certify that all code submitted is my own work; that I have not copied it from any other source. I also certify that I have not allowed my work to be copied by others.
 */

namespace Assignment2
{
    class ExpressionTree: ExpressionVisitor
    {
        private StringBuilder rootExpression = new StringBuilder();

        public StringBuilder RootExpression { get => rootExpression; set => rootExpression = value; }

        /// <summary>
        /// This method evaluates an expression
        /// </summary>
        /// <param name="e"></param>
        /// <returns></returns>
        public static object Evaluate(Expression e)
        {
            if (e.NodeType == ExpressionType.Constant)
                return e;
            return Expression.Lambda(e).Compile().DynamicInvoke();
        }

        public override Expression Visit(Expression node)
        {
            return base.Visit(node);
        }

        /// <summary>
        /// This method traverses the expression tree and use StringBuilder to re-write the entire expression. At the end,
        /// it evaluates the expression 
        /// </summary>
        /// <param name="node"></param>
        /// <returns></returns>
        protected override Expression VisitBinary(BinaryExpression node)
        {
            RootExpression.Append("(");

            Visit(node.Left);

            if (node.NodeType == ExpressionType.AddChecked)
            {
                RootExpression.Append(" + ");
            } 
            else if (node.NodeType == ExpressionType.SubtractChecked)
            {
                RootExpression.Append(" - ");
            }
            else if (node.NodeType == ExpressionType.MultiplyChecked)
            {
                RootExpression.Append(" * ");
            }
            else if (node.NodeType == ExpressionType.Divide)
            {
                RootExpression.Append(" / ");
            }
            else if (node.NodeType == ExpressionType.Power)
            {
                RootExpression.Append(" ^ ");
            }

            Visit(node.Right);

            RootExpression.Append(")");

            double evaluateResult = (double)Evaluate(node);

            return Expression.Constant(evaluateResult);
        }

        /// <summary>
        /// returns the node 
        /// </summary>
        /// <param name="node"></param>
        /// <returns></returns>
        protected override Expression VisitConstant(ConstantExpression node)
        {
            return node;
        }
    }
}
