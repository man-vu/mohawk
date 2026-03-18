import java.util.ArrayList;
import java.util.HashMap;
import java.util.concurrent.ConcurrentHashMap;

class Worker implements Runnable {
//    private static HashMap<Integer, Integer> theData = new HashMap();
    private static ConcurrentHashMap<Integer, Integer> theData = new ConcurrentHashMap<Integer, Integer>();
    private int counter;
    private static final int NUM_OF_THREADS = 20;
    private static final Object theLock = new Object();

    Worker(int counter) {
        this.counter = counter;
    }

    @Override
    public void run() {
//        synchronized (theLock) {
            theData.put(counter, counter);
            for (Integer key : theData.keySet()) {
                theData.put(key, counter++);
            }
//        }
    }

    public static void main(String[] args) {
        theData = new ConcurrentHashMap<>(20);
//        theData = new HashMap<>(20);

        ArrayList<Thread> threads = new ArrayList<>();
        for (int i = 1; i <= NUM_OF_THREADS; i++) {
            threads.add(new Thread(new Worker(i)));
        }

        for (int i = 0; i < NUM_OF_THREADS; i++) {
            threads.get(i).start();

            // Without this, the program would behave oddly
            try {
                threads.get(i).join();
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }

        // Solution 1
        for (Integer k : theData.keySet()) {
            int key = k;
            int value = theData.get(k);

            System.out.println("{" + key + ":" + value + "} ");
        }

        // Solution 2
//        synchronized (theLock) {
//            for (Integer k : theData.keySet()) {
//                int key = k;
//                int value = theData.get(k);
//
//                System.out.println("{" + key + ":" + value + "} ");
//            }
//        }
    }
}


