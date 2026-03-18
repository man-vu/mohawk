import java.util.Arrays;

public class Fibonacci {

    public static int recursive(int number) {
        if (number == 0) {
            return 0;
        }
        if (number == 1) {
            return 1;
        }

        return recursive(number - 2) + recursive(number - 1);
    }

    public static int dynamic_programming(int number) {
        int [] memo = new int[number + 1];
        memo[0] = 0;
        memo[1] = 1;

        for (int i = 2; i <= number; i++) {
            memo[i] = memo[i - 2] + memo[i - 1];
        }

        return memo[number];
    }

    public static int dynamic_programming_space_optimized(int number) {
        int a = 0, b = 1, c = a + b;

        for (int i = 2; i <= number; i++) {
            c = a + b;
            a = b;
            b = c;
        }

        return c;
    }

    static int fib(int n, int [] dp2)
    {
        if (n <= 1)
            return n;

        // Temporary variables to store
        // values of fib(n-1) & fib(n-2)
        int first, second;

        if (dp2[n - 1] != 0)
            first = dp2[n - 1];
        else
            first = fib(n - 1, dp2);

        if (dp2[n - 2] != 0)
            second = dp2[n - 2];
        else
            second = fib(n - 2, dp2);

        // Memoization
        dp2[n] = first + second;
        return dp2[n];
    }

    public static void main(String[] args) {
        int num = 9;

        int recursive = recursive(num);
        int dp = dynamic_programming(num);
        int dp_space_optimized = dynamic_programming_space_optimized(num);
        int top_down_dp = fib(num, new int[num + 1]);

        System.out.println(recursive);
        System.out.println(dp);
        System.out.println(dp_space_optimized);
        System.out.println(top_down_dp);
    }
}
