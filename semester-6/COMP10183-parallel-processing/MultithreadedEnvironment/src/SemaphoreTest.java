import java.util.concurrent.Semaphore;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Class to demonstrate the use of Semaphore
 * @author Davis Fiore
 */
public class SemaphoreTest
{
    private static AtomicInteger counter = new AtomicInteger(0);

    /**
     * This class represent threads that access a resource
     * using a semaphore
     */
    static private class Worker implements Runnable {

        private final Semaphore sem;

        /**
         * Constructor that initialize the thread with the global
         * Semaphore
         * @param exchanger Exchanger for the app
         */
        public Worker(final Semaphore sem) {
            this.sem = sem;
        }

        /**
         * Main thread method that acquire and release a semaphore
         * with an other thread
         */
        @Override
        public void run() {

            try {
                // Acquire a semaphore
                sem.acquire();
                int currCount = counter.incrementAndGet();

                // Display count thread (must be less or equal 3)
                System.out.println("The current number of thread " +
                        "Accessing the resource is " + currCount);

                // Release the semaphore
                counter.decrementAndGet();
                sem.release();

            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
    }

    /**
     * Main method to test an Semaphore
     * @param args
     */
    public static void main(String[] args)  {

        // Create a semaphore for maximum 3 threads at a time
        Semaphore sem = new Semaphore(3, true);


        // Create many threads
        for (int i = 0; i < 100; i++)
            new Thread(new Worker(sem)).start();
    }
}