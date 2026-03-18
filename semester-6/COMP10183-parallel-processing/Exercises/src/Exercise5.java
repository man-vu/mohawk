public class Exercise5 {
    private static int counter = 0;

    public static void main(String[] args) {
        try {
            Summer doWork = new Summer();
            Summer moreWork = new Summer();
            doWork.start();
            moreWork.start();
            doWork.join();
            moreWork.join();
        } catch (InterruptedException e) {
            System.err.println(e);
        }
        System.out.printf("At the end we have: %,d\n", counter);
    }

    static class Summer extends Thread {
        private final static Object countLock = new Object();

        public void run() {
            int howmany = 10000;
            synchronized (countLock) {
                while (howmany > 0) {

                    counter++;
                    howmany--;
//                    System.out.println("counter = " + counter + ", howmany = " + howmany);
                }

            }
        }

    }

}
