import java.util.Arrays;

public class Test {
    // val[] is for storing maximum profit for each weight
// wt[] is for storing weights
// n number of item
// W maximum capacity of bag
// dp[W+1] to store final result
    static int KnapSack(int val[], int wt[], int n, int W) {
        // array to store final result
        //dp[i] stores the profit with KnapSack capacity "i"
        int[] dp = new int[W + 1];

        //initially profit with 0 to W KnapSack capacity is 0
        Arrays.fill(dp, 0);

        // iterate through all items
        for (int i = 0; i < n; i++) {
            //traverse dp array from right to left
            for (int j = W; j >= wt[i]; j--)
                dp[j] = Math.max(dp[j], val[i] + dp[j - wt[i]]);

            int a = 0;
        }




    /*above line finds out maximum of dp[j](excluding ith element value)
    and val[i] + dp[j-wt[i]] (including ith element value and the
    profit with "KnapSack capacity - ith element weight") */
        return dp[W];
    }

    static int knapSack2(int W, int wt[],
                         int val[], int n) {
        // matrix to store final result
        int mat[][] = new int[2][W + 1];

        // iterate through all items
        int i = 0;
        while (i < n) // one by one traverse each element
        {
            int j = 0; // traverse all weights j <= W

            // if i is odd that mean till now we have odd
            // number of elements so we store result in 1th
            // indexed row
            if (i % 2 != 0) {
                while (++j <= W) // check for each value
                {
                    if (wt[i] <= j) // include element
                    {
                        mat[1][j] = Math.max(val[i] + mat[0][j - wt[i]],
                                mat[0][j]);
                    } else // exclude element
                    {
                        mat[1][j] = mat[0][j];
                    }
                }

            }

            // if i is even that means till now
            // we have even number of elements
            // so we store result in 0th indexed row
            else {
                while (++j <= W) {
                    if (wt[i] <= j) {
                        mat[0][j] = Math.max(val[i] + mat[1][j - wt[i]],
                                mat[1][j]);
                    } else {
                        mat[0][j] = mat[1][j];
                    }
                }
            }
            i++;
        }

        // Return mat[0][W] if n is odd, else mat[1][W]
        return (n % 2 != 0) ? mat[0][W] : mat[1][W];
    }

    static int max(int a, int b) {
        return (a > b) ? a : b;
    }

    // Returns the maximum value that
    // can be put in a knapsack of
    // capacity W
    static int knapSack(int W, int wt[],
                        int val[], int n) {
        int i, w;
        int K[][] = new int[n + 1][W + 1];

        // Build table K[][] in bottom up manner
        for (i = 0; i <= n; i++) {
            for (w = 0; w <= W; w++) {
                if (i == 0 || w == 0)
                    K[i][w] = 0;
                else if (wt[i - 1] <= w)
                    K[i][w]
                            = max(val[i - 1]
                                    + K[i - 1][w - wt[i - 1]],
                            K[i - 1][w]);
                else
                    K[i][w] = K[i - 1][w];
            }
        }

        return K[n][W];
    }

    // Driver code
    public static void main(String[] args) {
        int val[] = {30, 20, 15, 75, 30, 50, 60, 5, 10, 15, 10, 15, 10, 25, 50, 50, 50, 75, 30, 20, 25, 5, 60, 10, 60, 60, 50, 25, 75, 30, 30, 15, 40, 15, 15, -30, 20, -15, 15, 6, 10, 5, 40, 40, 20, 20, 10, 60, 20, 10, 8, 20, 20, 50, 40, 30, 40, 40, 15, 15, 15, 30, 15, 10, 20, 35, 60, 100, 15, 30, 20, 30, 20, 50, 15, 20, 30, 25, 30, 10, 60, 20, 30, 30, 25, 10, 15, 5, 50, 1, 20, 40, 100, 15, 60, 20, 30, 30, 25, 10, 20, 25, 40, 50, 50, -40, 25, 30, 20, 40, 25, 50, 25, 20, 30, 25, 8, 90, 20, 15, 100, 30, 5, 20, 50, 40, 60, 20, 130, 40, 30, 100, 15, 2, -20, -10, 50, 20, 30, 15, 10, 15, 35, 20, 10, 30, 20, 10, 20, 50, 12, 50, 15, 25, 20, 25, 45, 60, 20, 50, 10, 30, 15, 20, 25, 15, 20, 10, 40, 15, 20, 20, 100, 20, 55, 75, 10, 30, 50, 50, 50, 15, 50, 50, 50, 85, 100, 5, 10, 30, 60, 15, 75, 20, 30, 60, 25, 45, 15, 15, 50, 50, 30, 100, 60, 20, 50, 30, 80, 130, 70, 50, 50, 50, 50, 75, 10, 50, -500, 100, 30, 20, 40, 50, 30, 125, 85, 15, 100, 55, 100, 50, 50, 35, 12, 100, 30, 35, 20, 50, 15, 60, 20, 100, 100, 50, 35, 30, 60, 125, 55, 100, 75, 175, 50, -10, 20, 30, 50, 25, 60, 5, 35, 15, 30, 20, 50, 60, 20, 75, 60, 25, 50, 50, 75, 20, 110, 35, 35, 25, 15, 15, 30, 40, 40, 100, 125, 50, 80, 50, 100, 45, 60, 100, -30, 75, 75, 50, 30, 50, 10, 20, 75, 25, 120, 50, 25, 40, 100, 50, 20, 40, 15, 15, 25, 50, 125, 100, 50, 20, 50, 75, 50, 60, 75, 20, 15, 50, 20, 25, 45, 10, 60, 45, 80, 50, 100, 30, 50, 25, 30, 15, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 40, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 50, 75, 60, 50, 130, 40, 40, 80, 150, 150, 150, 30, 30, 30, 15, 80, 50, 80, 60, 80, 50, 80, 30, 20, 25, 25, 15, 30},
                wt[] = {8, 9, 39, 156, 8, 183, 168, 14, 41, 31, 36, 4, 3, 14, 13, 13, 116, 75, 41, 24, 39, 1, 26, 10, 68, 43, 126, 6, 106, 46, 46, 50, 18, 11, 11, 19, 13, 24, 34, 8, 6, 9, 19, 48, 44, 5, 20, 70, 16, 3, 10, 14, 5, 73, 58, 28, 73, 10, 4, 18, 4, 23, 11, 6, 9, 13, 15, 33, 9, 30, 9, 24, 5, 108, 39, 13, 15, 56, 88, 20, 110, 20, 45, 55, 81, 18, 11, 1, 79, 0, 39, 21, 184, 21, 51, 15, 40, 119, 20, 78, 69, 18, 40, 58, 93, 50, 48, 15, 29, 103, 29, 48, 19, 68, 68, 25, 18, 180, 33, 34, 173, 34, 1, 9, 49, 41, 38, 13, 185, 85, 109, 138, 31, 34, 5, 3, 138, 43, 59, 4, 41, 11, 34, 49, 5, 25, 31, 10, 15, 60, 9, 96, 35, 14, 9, 20, 49, 23, 29, 83, 10, 71, 15, 28, 29, 59, 15, 3, 81, 12, 30, 13, 166, 5, 18, 19, 3, 75, 130, 88, 28, 15, 13, 24, 118, 73, 136, 6, 3, 45, 65, 11, 40, 35, 28, 45, 49, 51, 4, 4, 116, 131, 24, 36, 99, 36, 20, 73, 73, 245, 191, 150, 188, 113, 20, 63, 11, 33, 1350, 238, 83, 60, 85, 79, 63, 256, 79, 45, 183, 81, 40, 96, 68, 38, 3, 210, 40, 64, 146, 80, 29, 43, 55, 238, 213, 78, 89, 60, 65, 136, 111, 78, 41, 136, 74, 24, 35, 75, 20, 31, 121, 6, 28, 9, 38, 163, 81, 15, 49, 59, 170, 89, 215, 75, 156, 19, 120, 70, 70, 95, 75, 30, 8, 133, 94, 63, 261, 88, 58, 73, 165, 34, 43, 150, 54, 194, 99, 20, 131, 80, 28, 70, 88, 50, 259, 161, 58, 138, 119, 24, 34, 10, 10, 31, 18, 78, 39, 110, 13, 68, 50, 136, 110, 79, 23, 5, 26, 78, 71, 14, 89, 18, 88, 40, 118, 56, 158, 33, 118, 6, 23, 20, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 10, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 90, 213, 143, 55, 128, 125, 140, 173, 155, 100, 100, 83, 83, 83, 14, 166, 80, 160, 60, 191, 20, 181, 78, 13, 10, 36, 16, 38}, W = 1000, n = 402;
        System.out.println(knapSack2(W, wt, val, n));
    }
}
