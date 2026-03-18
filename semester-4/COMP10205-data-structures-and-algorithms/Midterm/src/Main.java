import java.io.File;
import java.util.ArrayList;
import java.util.Scanner;

// --   STARTER CODE given to read the data files --

// YOUR NAME and STUDENT # must be placed here

public class Main {

    /**
     * Refactored method for printing execution time
     *
     * @param startTime
     * @param stopTime
     */
    private static void printExecutionTime(long startTime, long stopTime) {
        // END TIMED EXECUTION
        System.out.print("\nExecution completed ");
        System.out.printf(" [Time = %d us/ %d ms / %d s]\n",
                (stopTime - startTime) / 1000,
                (stopTime - startTime) / 1000000,
                (stopTime - startTime) / 1000000000);
    }

    public static void main(String[] args) {
        System.out.println("CODE COMPLETED BY (MAN VU - 000801665)");
        Q1();
        Q2();
    }

    //--------------------------------------------- Question # 1 ----------------------------------------------------

    public static void Q1() {
        final int N = 100;
        final int MIN_VALUE = 1000;
        final int MAX_VALUE = 100999;
        final int R = 100000;
        final int M = 1000;

        // Code just prints to screen - You may put into any data structure
        int[] arr = new int[MAX_VALUE + 1];
        int[] searches = new int[M];

        try {
            Scanner sin = new Scanner(new File("src/Q1.txt"));
            for (int i = 0; i < N; i++) {
                for (int j = 0; j < N; j++) {
                    int x = sin.nextInt();
//                    System.out.printf("%10d", x);

                    arr[x]++;
                }
            }
        } catch (Exception ex) {
            System.out.println("Error reading file " + ex.getMessage());
        }

        // Read in Search.txt

        try {
            Scanner sin = new Scanner(new File("src/Search.txt"));
            int count = 0;
            while (sin.hasNext()) {
                int x = sin.nextInt();
//                System.out.printf("%10d\n", x);
                searches[count++] = x;
            }
        } catch (Exception ex) {
            System.out.println("Error reading file " + ex.getMessage());
        }

        Q1_A(arr);
        Q1_B(arr, searches, MAX_VALUE);
    }

    // Solve Part A Here - You may add parameters and change return types

    public static void Q1_A(int[] arr) {
        long startTime = System.nanoTime();

        int totalValue = 0;
        for (int i = 7000; i <= 8500; i++) {
            if (arr[i] != 0) {
                totalValue += arr[i];
            }
        }

        long stopTime = System.nanoTime();

        printExecutionTime(startTime, stopTime);

        System.out.println(totalValue);
    }

    public static void Q1_B(int[] arr, int[] searches, int MAX_VALUE) {
        long startTime = System.nanoTime();

        int matches = 0;
        int matchesSum = 0;
        for (int i = 0; i < searches.length; i++) {
            if (searches[i] > MAX_VALUE) continue;
            if (arr[searches[i]] > 0) {
                matches++;
                matchesSum += searches[i];
                arr[searches[i]]--;
            }
        }

        long stopTime = System.nanoTime();

        printExecutionTime(startTime, stopTime);

        System.out.println(matches);
        System.out.println(matchesSum);
    }

    public static void Q1_C() {

    }

    //------------------------------- Question #2 -----------------------------------------------------------

    public static void Q2() {

        // Read data from CSV file for Lawn Mower Parts

        SimpleHashSet<LawnMowerPart> hashSet = new SimpleHashSet<>();


        try {
            Scanner parts = new Scanner(new File("src/LawnMowerParts.csv"));
            while (parts.hasNext()) {
                String[] fields = parts.nextLine().split(",");
                String model = fields[0];
                String revision = fields[1];
                String description = fields[2];
                double cost = Double.valueOf(fields[3]);

                hashSet.insert(new LawnMowerPart(model, revision, description, cost));
            }
            parts.close();

        } catch (Exception ex) {
            System.out.println(ex.getMessage());
        }


        // Read data from Sales


        double totalValue = 0.0;
        int noSales = 0;



        try {
            Scanner salesInput = new Scanner(new File("src/Sales.csv"));
            while (salesInput.hasNext()) {
                String[] fields = salesInput.nextLine().split(",");
                String model = fields[0];
                String revision = fields[1];
                int quantity = Integer.valueOf(fields[2]);

                LawnMowerPart temp = new LawnMowerPart(model, revision);

                LawnMowerPart searchResult = hashSet.get(temp);
                if (searchResult != null) {
                    searchResult.incrementQuantity(quantity);
                }
            }
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
        }

        long startTime = System.nanoTime();

        for (ArrayList<LawnMowerPart> mowerPartArrayList : hashSet.buckets) {
            for (LawnMowerPart mowerPart : mowerPartArrayList) {
                if (mowerPart.getQuantity() != 0) {
                    totalValue += mowerPart.getQuantity() * mowerPart.getCost();
                }
            }
        }

        long stopTime = System.nanoTime();

        printExecutionTime(startTime, stopTime);

        System.out.printf("%.2f\n", totalValue);

        startTime = System.nanoTime();

        for (ArrayList<LawnMowerPart> mowerPartArrayList : hashSet.buckets) {
            for (LawnMowerPart mowerPart : mowerPartArrayList) {
                if (mowerPart.getQuantity() == 0) {
                    noSales++;
                }
            }
        }

        stopTime = System.nanoTime();

        printExecutionTime(startTime, stopTime);

        System.out.println(noSales);
    }
}



