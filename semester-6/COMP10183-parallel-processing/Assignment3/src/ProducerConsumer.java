import java.io.File;
import java.io.FileFilter;
import java.util.concurrent.*;

/**
 * ProducerConsumer
 * <p/>
 * Producer and consumer tasks in a desktop search application
 *
 * @author Brian Goetz and Tim Peierls
 */
public class ProducerConsumer {
    static class FileCrawler implements Runnable {
        private final BlockingQueue<File> fileQueue;
        private final FileFilter fileFilter;
        private final File root;
        private final File POISON;

        public FileCrawler(BlockingQueue<File> fileQueue,
                           final FileFilter fileFilter,
                           File root, File poison) {
            this.fileQueue = fileQueue;
            this.root = root;
            this.fileFilter = f -> f.isDirectory() || fileFilter.accept(f);
            POISON = poison;
        }

        private boolean alreadyIndexed(File f) {
            return false;
        }

        public void run() {
            try {
                crawl(root);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            } finally {
                while (true) {
                    try {
                        for (int i = 0; i < N_CONSUMERS; i++)
                            fileQueue.put(POISON);
                        break;
                    } catch (InterruptedException e) {
                        //...
                    }
                }
            }
        }

        private void crawl(File root) throws InterruptedException {
            File[] entries = root.listFiles(fileFilter);
            if (entries != null) {
                for (File entry : entries)
                    if (entry.isDirectory())
                        crawl(entry);
                    else if (!alreadyIndexed(entry))
                        fileQueue.put(entry);
            }
        }
    }

    static class Indexer implements Runnable {
        private final BlockingQueue<File> queue;
        private final File POISON;

        public Indexer(BlockingQueue<File> queue, File poison) {
            this.queue = queue;
            POISON = poison;
        }

        public void run() {
            try {
                while (true) {
                    File take = queue.take();
                    indexFile(take);

                    if (take == POISON) {
                        break;
                    }
                }

            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        }

        public void indexFile(File file) {
            if (file != POISON) {
                count++;
//                System.out.println(count);
            }
        }
    }

    private static final int BOUND = 10;
    private static final int N_CONSUMERS = Runtime.getRuntime().availableProcessors();
    private static volatile int count;

    public static void startIndexing(File[] roots) {
        BlockingQueue<File> queue = new LinkedBlockingQueue<File>(BOUND);
        FileFilter filter = file -> true;

        File poison = new File("__???__");

        // Start thread for Producer
        for (File root : roots)
            new Thread(new FileCrawler(queue, filter, root, poison)).start();


        // Start Consumer threads
        Thread[] threads = new Thread[N_CONSUMERS];
        for (int i = 0; i < N_CONSUMERS; i++)
            threads[i] = new Thread(new Indexer(queue, poison));

        for (int i = 0; i < N_CONSUMERS; i++)
            threads[i].start();


        for (int i = 0; i < N_CONSUMERS; i++) {
            try {
                threads[i].join();
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }

        System.out.println("Number of files = " + count);

    }

    public static void main(String[] args) {
        count = 0;
        File[] roots = new File[1];
        File file = new File("/Users/man/Library/Mobile Documents/com~apple~CloudDocs/Desktop/Software Development/Semester 6/Parallel Processing/test10183");
        roots[0] = file;

        startIndexing(roots);
    }
}

