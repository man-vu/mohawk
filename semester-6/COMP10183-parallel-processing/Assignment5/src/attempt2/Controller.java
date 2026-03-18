package attempt2;

import javafx.collections.FXCollections;
import javafx.collections.ObservableList;
import javafx.concurrent.Task;
import javafx.event.Event;
import javafx.fxml.FXML;
import javafx.scene.control.Label;
import javafx.scene.control.ListView;
import javafx.scene.control.TextField;

import java.io.File;
import java.io.FileFilter;
import java.util.ArrayList;
import java.util.concurrent.*;

public class Controller {
    private Main main;
    private Task<ObservableList<String>> fileCrawlerTask;

    @FXML
    TextField directoryNameTextBox;
    @FXML
    TextField fileNameTextBox;
    @FXML
    ListView fileListView = new ListView();
    @FXML
    Label fileCountLabel = new Label();


    public void setMain(Main main) {
        this.main = main;
    }

    @FXML
    public void searchButtonPressed(Event event) {
        // Get file directory
        String directoryName = directoryNameTextBox.getText();
        // Get file name
        String fileName = fileNameTextBox.getText();

        directoryName = "/Users/man/Library/Mobile Documents/com~apple~CloudDocs/Desktop/Software Development/Semester 6/Parallel Processing/test10183";
//        fileName = ".*\\.*";

        File directoryPath = new File(directoryName);
        File filesList[] = directoryPath.listFiles();

        String finalFileName = fileName;
        fileCrawlerTask = new Task<>() {
            @Override
            protected ObservableList<String> call() {
                int numberOfFile = 0;
                ObservableList<String> filenames = FXCollections.observableArrayList();
                try {
                    ArrayList<Future> tasks = startIndexing(filesList, finalFileName);
                    for (Future future : tasks) {
                        for (File file : (ArrayList<File>) future.get()) {
                            filenames.add(file.getAbsolutePath());
                            numberOfFile++;
                        }
                    }
                } catch (InterruptedException | ExecutionException e) {
                    e.printStackTrace();
                }
                updateMessage(String.valueOf(numberOfFile));
                return filenames;
            }
        };

        fileCrawlerTask.setOnSucceeded(e -> {
            //Bind the list view to present the result
            fileListView.itemsProperty().bind(fileCrawlerTask.valueProperty());
            fileCountLabel.textProperty().bind(fileCrawlerTask.messageProperty());
        });

        fileCrawlerTask.setOnFailed(e -> fileCrawlerTask.getException().printStackTrace());

        new Thread(fileCrawlerTask).start();
    }

    static class FileCrawlerProducer implements Runnable {
        private final BlockingQueue<File> fileQueue;
        private final FileFilter fileFilter;
        private final File root;


        public FileCrawlerProducer(BlockingQueue<File> fileQueue, final FileFilter fileFilter, File root) {
            this.fileQueue = fileQueue;
            this.root = root;
            this.fileFilter = f -> f.isDirectory() || fileFilter.accept(f);
        }

        private boolean alreadyIndexed(File f) {
            return fileQueue.contains(f);
        }

        public void run() {
            try {
                crawl(root);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        }

        private void crawl(File root) throws InterruptedException {
            File[] entries = root.listFiles(fileFilter);

            if (entries != null) {
                for (File entry : entries)
                    if (entry.isDirectory())
                        crawl(entry);
                    else if (!alreadyIndexed(entry)) {
                        fileQueue.put(entry);
                    }
            } else {
//                System.out.println(root.toPath().getFileName());
                if (!root.toPath().getFileName().equals(".DS_Store"))
                fileQueue.put(root);
            }
        }
    }

    static class FileCrawlerConsumer implements Callable<ArrayList<File>> {
        private final BlockingQueue<File> queue;
        private final ArrayList<File> fileArrayList = new ArrayList<>();
        private String filename;

        public FileCrawlerConsumer(BlockingQueue<File> queue, String filename) {
            this.queue = queue;
            this.filename = filename;
        }

        public ArrayList<File> call() {
            try {
                while (true) {
                    File take = queue.take();
                    indexFile(take);
                }
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }

            return fileArrayList;
        }

        public void indexFile(File file) {
            //Check the file name by method matches and add to the blocking queue
            if (file.getName().contains(filename)) {
//                System.out.println(file.getAbsolutePath());
                fileArrayList.add(file);
            }
        }
    }

    private static final FileFilter filter = file -> true;
    private static final int BOUND = 10;
    private static final int AVAILABLE_PROCESSORS = Runtime.getRuntime().availableProcessors();
    private static final int N_PRODUCERS = AVAILABLE_PROCESSORS / 3;
    private static final int N_CONSUMERS = AVAILABLE_PROCESSORS - N_PRODUCERS;
    private static final File POISON = new File("");

    public ArrayList<Future> startIndexing(File[] roots, String filename) {
        ArrayList<Future> tasks = new ArrayList<>();
        BlockingQueue<File> queue = new LinkedBlockingQueue<>(BOUND);

        final ExecutorService pes = Executors.newFixedThreadPool(N_PRODUCERS);
        final ExecutorService ces = Executors.newFixedThreadPool(N_CONSUMERS);

        for (int i = 0; i < roots.length; i++) {
            pes.submit(new FileCrawlerProducer(queue, filter, roots[i]));
        }

        for (int i = 0; i < N_CONSUMERS; i++) {
            Future task = ces.submit(new FileCrawlerConsumer(queue, filename));
            tasks.add(task);
        }

        shutdownAndAwaitTermination(pes);
        shutdownAndAwaitTermination(ces);

        return tasks;
    }

    void shutdownAndAwaitTermination(ExecutorService pool) {
        pool.shutdown(); // Disable new tasks from being submitted
        try {
            // Wait a while for existing tasks to terminate
            if (!pool.awaitTermination(200, TimeUnit.MILLISECONDS)) {
                pool.shutdownNow(); // Cancel currently executing tasks
                // Wait a while for tasks to respond to being cancelled
                if (!pool.awaitTermination(200, TimeUnit.MILLISECONDS))
                    System.err.println("Pool did not terminate");
            }
        } catch (InterruptedException ie) {
            // (Re-)Cancel if current thread also interrupted
            pool.shutdownNow();
            // Preserve interrupt status
            Thread.currentThread().interrupt();
        }
    }
}
