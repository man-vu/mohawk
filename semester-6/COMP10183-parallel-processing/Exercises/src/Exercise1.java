import java.util.ArrayList;
import java.util.concurrent.atomic.AtomicInteger;


public class Exercise1 implements Runnable {
    private static int num = 0;
    private static volatile int counter1 = 0;
    private static AtomicInteger counter = new AtomicInteger(0);
    private static final Object lock = new Object();

    public void synchronizedIncrement() {
        synchronized (lock) {
            num += 1;

            System.out.print(num + " ");
        }
    }

    public void testAtomicInteger() {
        int result = counter.incrementAndGet();
        System.out.print(result + " ");
    }

    public void testVolatileInteger() {
        counter1 += 1;

        System.out.print(counter1 + " ");
    }

    public static void main(String args[]) {
        ArrayList<Thread> threads = new ArrayList<>();
        for (int i = 0; i < 10; i++) {
            threads.add(new Thread(new Exercise1()));
        }

        for (int i = 0; i < 10; i++) {
            threads.get(i).start();
            try {
                threads.get(i).join();
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
    }

    public void run() {
        for (int i = 10; i >= 0; i--) {
            testVolatileInteger();
        }
    }
}