import java.util.ArrayList;
import java.util.HashMap;
import java.util.concurrent.ConcurrentHashMap;

public class Exercise4 {
    private static HashMap<Integer, Double> bank;
    private static final int NUM_OF_THREADS = 20;

    static class Worker implements Runnable {
        @Override
        public void run() {
            Double balance = bank.get(1);
            if (balance > 1000) {
                Double newBalance = bank.get(1) - 1000;

                bank.put(1, newBalance);
            }


        }
    }

    public static void main(String[] args) {
        bank = new HashMap();
        bank.put(1, 5000.00);

        ArrayList<Thread> threads = new ArrayList<>();
        for (int i = 1; i <= NUM_OF_THREADS; i++) {
            threads.add(new Thread(new Worker()));
        }

        for (int i = 0; i < NUM_OF_THREADS; i++) {
            threads.get(i).start();
            System.out.println(bank.get(1));
        }

    }
}
