import java.io.File;
import java.io.FileNotFoundException;
import java.util.Scanner;

public class Assignment5 {
    final static int INTERVAL_TIME = 30;

    public static void main(String[] args) {
        LinkedQueue<Customer>[] normalQueues;
        LinkedQueue<Customer>[] expressQueues;
        int[] normalWaitTimes;
        int[] expressWaitTimes;

        int nCustomers = 0;
        int nNormalQueues = 0;
        int nExpressQueues = 0;
        int x = 0;

        try {
            File file = new File("src/CustomerData.txt");
//            File file = new File("src/CustomerData_Example.txt");
            Scanner myReader = new Scanner(file);

            if (myReader.hasNextLine()) {
                nExpressQueues = myReader.nextInt();
                nNormalQueues = myReader.nextInt();
                x = myReader.nextInt();
            }

            normalQueues = new LinkedQueue[nNormalQueues];
            expressQueues = new LinkedQueue[nExpressQueues];
            normalWaitTimes = new int[nNormalQueues];
            expressWaitTimes = new int[nExpressQueues];

            if (myReader.hasNextLine()) {
                nCustomers = myReader.nextInt();
            }

            while (nCustomers-- > 0) {
                int nItems = myReader.nextInt();
                Customer customer = new Customer(nItems);


                int minIndexOfExpressQueues = getMinIndexOfLinkedQueues(expressWaitTimes);
                int minIndexOfNormalQueues = getMinIndexOfLinkedQueues(normalWaitTimes);

                if (nItems <= x && expressWaitTimes[minIndexOfExpressQueues] <= normalWaitTimes[minIndexOfNormalQueues]) {
                    addCustomerToLinkedQueue(expressQueues, expressWaitTimes, customer, minIndexOfExpressQueues);
                } else {
                    addCustomerToLinkedQueue(normalQueues, normalWaitTimes, customer, minIndexOfNormalQueues);
                }
            }

            myReader.close();

            int totalTime = Math.max(expressWaitTimes[maxIndex(expressWaitTimes)], normalWaitTimes[maxIndex(normalWaitTimes)]);

            for (int i = 0; i < expressQueues.length; i++) {
                System.out.printf("Checkout(Express)# %d (Est Time = %d s) = %s\n", i + 1, expressWaitTimes[i], expressQueues[i].toString());
            }

            for (int i = 0; i < normalQueues.length; i++) {
                System.out.printf("Checkout(Normal) # %d (Est Time = %d s) = %s\n", expressQueues.length + i + 1, normalWaitTimes[i], normalQueues[i].toString());
            }

            System.out.printf("Time to clear store of all customers = %d s\n", totalTime);

            // Part B
            System.out.println("\nPART B - Number of customers in line after each half minute (30s)");
            StringBuilder top = new StringBuilder("t(s)   ");

            for (int i = 0; i < expressQueues.length + normalQueues.length; i++) {
                top.append("Line ").append(i + 1).append("   ");
            }

            System.out.println(top);

            int intervalTimePoint = 0;
            int [] elapsedTimesExpressQueues = new int[expressWaitTimes.length];
            int [] elapsedTimesNormalQueues = new int[normalWaitTimes.length];

            while (totalTime + INTERVAL_TIME >= intervalTimePoint) {
                String output = intervalTimePoint + "s   ";

                output  = simulate(expressQueues, elapsedTimesExpressQueues, output);
                output  = simulate(normalQueues, elapsedTimesNormalQueues, output);

                if (intervalTimePoint != 0)
                    System.out.println(output);
                intervalTimePoint += INTERVAL_TIME;
            }
        } catch (FileNotFoundException e) {
            System.out.println("An error occurred.");
            e.printStackTrace();
        }
    }

    /**
     * This method simulates how the queues are processed
     * @param linkedQueues
     * @param elapsedTimes
     * @param output
     * @return
     */
    private static String simulate(LinkedQueue<Customer>[] linkedQueues, int[] elapsedTimes, String output) {
        StringBuilder outputBuilder = new StringBuilder(output);
        for (int i = 0; i < linkedQueues.length; i++) {
            if (!linkedQueues[i].isEmpty()) {

                if (elapsedTimes[i] >= linkedQueues[i].peek().calculateServeTime()) {
                    int requiredTime = linkedQueues[i].dequeue().calculateServeTime();

                    if (!linkedQueues[i].isEmpty())
                        elapsedTimes[i] = elapsedTimes[i] - requiredTime;
                }
            }

            outputBuilder.append(linkedQueues[i].size()).append("   ");
            elapsedTimes[i] += INTERVAL_TIME;
        }
        output = outputBuilder.toString();
        return output;
    }

    /**
     * This method adds a customer to a linked queue
     * @param queue
     * @param waitTimes
     * @param c
     * @param minIndex
     */
    private static void addCustomerToLinkedQueue(LinkedQueue<Customer>[] queue, int[] waitTimes, Customer c, int minIndex) {
        if (queue[minIndex] == null) {
            queue[minIndex] = new LinkedQueue<>();
        }

        queue[minIndex].enqueue(c);
        waitTimes[minIndex] += c.calculateServeTime();
    }

    /**
     * This method determines the index of linked queues which has the minimum wait time
     * @param waitTimes
     * @return
     */
    private static int getMinIndexOfLinkedQueues(int[] waitTimes) {
        int minIndex = 0;
        for (int i = 1; i < waitTimes.length; i++) {
            if (waitTimes[minIndex] > waitTimes[i]) {
                minIndex = i;
            }
        }
        return minIndex;
    }

    /**
     * This method determines the index of linked queues which has the maximum wait time
     * @param waitTimes
     * @return
     */
    private static int maxIndex(int[] waitTimes) {
        int maxIndex = 0;
        for (int i = 1; i < waitTimes.length; i++) {
            if (waitTimes[maxIndex] < waitTimes[i]) {
                maxIndex = i;
            }
        }
        return maxIndex;
    }
}
