public class NoVisibility {
    private static boolean ready;
//    private static volatile boolean ready;
    private static final Object lock = new Object();

    public static void main(String[] args) throws InterruptedException {
        new Thread(() -> {
            // Solution 2
            synchronized (lock) {
                while (true) {
                    if (ready) {
                        System.out.println("Reader Thread - Flag change received. Finishing thread.");
                        break;
                    }
                }
            }
        }).start();

        // Solution 2
        synchronized (lock) {
            Thread.sleep(500);
            System.out.println("Writer thread - Changing flag...");
            ready = true;
        }
    }
}