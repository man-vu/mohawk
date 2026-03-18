import java.util.ArrayList;


public class Exercise2 implements Runnable {
    private static int num;
    private static final Object lock = new Object();

    public void synchronizedIncrement() {
        synchronized (lock) {
            num += 1;

            System.out.print(num + " ");
        }
    }

    public static void main(String args[]) {
        num = 0;
        ArrayList<Thread> threads = new ArrayList<>();
        for (int i = 0; i < 10; i++) {
            threads.add(new Thread(new Exercise2()));
        }

        for (int i = 0; i < 10; i++) {
            threads.get(i).start();
        }
    }

    public void run() {
        for (int i = 10; i >= 0; i--) {
            synchronizedIncrement();
        }
    }
}