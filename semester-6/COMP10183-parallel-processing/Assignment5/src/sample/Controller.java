package sample;

import javafx.collections.FXCollections;
import javafx.collections.ObservableList;
import javafx.concurrent.Task;
import javafx.event.Event;
import javafx.fxml.FXML;
import javafx.scene.control.Label;
import javafx.scene.control.TextField;
import javafx.scene.control.ListView;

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

        directoryName = "/Users/man/Library/Mobile Documents/com~apple~CloudDocs/Desktop/Software Development/";
        fileName = ".*\\.*";

        File directoryPath = new File(directoryName);
        File filesList[] = directoryPath.listFiles();

        String finalFileName = fileName;
        fileCrawlerTask = new Task<>() {
            @Override
            protected ObservableList<String> call() {
                int numberOfFile = 0;
                ObservableList<String> filenames = FXCollections.observableArrayList();
                try {
                    ArrayList<Future> futureArrayList = startIndexing(filesList, finalFileName);
                    for (Future future : futureArrayList) {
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
        private final File POISON;
        private final int NUMBER_OF_POISON;

        public FileCrawlerProducer(BlockingQueue<File> fileQueue,
                                   final FileFilter fileFilter,
                                   File root, File poison, int NUMBER_OF_POISON) {
            this.fileQueue = fileQueue;
            this.root = root;
            this.fileFilter = f -> f.isDirectory() || fileFilter.accept(f);
            this.POISON = poison;
            this.NUMBER_OF_POISON = NUMBER_OF_POISON;
        }

        //Check if the file is in the queue, I used the built-in function
        private boolean alreadyIndexed(File f) {
            return fileQueue.contains(f);
        }

        public void run() {
            try {
                crawl(root);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            } finally {
                while (true) {
                    try {
                        // Print out the threads which has just finished their jobs
                        System.out.println(Thread.currentThread().getName()
                                + " - FileCrawlerProducer is done, try poison all the consumers!");
                        // poison all threads
                        for (int i = 0; i < NUMBER_OF_POISON; i++) {
                            fileQueue.put(POISON);
                        }
                        break;
                    } catch (InterruptedException e) {
                        e.printStackTrace();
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
                    else if (!alreadyIndexed(entry)) {
                        fileQueue.put(entry);
                    }
            }
            //put two roots file into the queue, I forgot it in the assignment 3 and I lost two root files.
            else {
                fileQueue.put(root);
            }
        }
    }

    static class FileCrawlerConsumer implements Callable<ArrayList<File>> {
        private final BlockingQueue<File> queue;
        private final File POISON;
        private ArrayList<File> fileArrayList = new ArrayList<>();
        private String filename;

        public FileCrawlerConsumer(BlockingQueue<File> queue, File poison, String filename) {
            this.queue = queue;
            this.POISON = poison;
            this.filename = filename;
        }

        public ArrayList<File> call() {
            try {

                while (true) {
                    //Check if file is poison, if yes, break. Return the array list of file to the future
                    File take = queue.take();
                    if (take == POISON) {
                        return fileArrayList;
                    }
                    //if no, continue the loop
                    indexFile(take);
                }
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }

            return fileArrayList;
        }

        public void indexFile(File file) {
            //Check the file name by method matches and add to the blocking queue
            if (file.getName().matches(filename)) {
                System.out.println(file.getAbsolutePath());
                fileArrayList.add(file);
            }
        }
    }

    private static final int BOUND = 10;
    private static final int N_CONSUMERS = Runtime.getRuntime().availableProcessors();

    public ArrayList<Future> startIndexing(File[] roots, String filename) throws InterruptedException {
        //Array of futures to save results from indexer
        ArrayList<Future> futureArrayList = new ArrayList<>();
//        //Create the thread pool, some more extra
//
//        ExecutorService executor = Executors.newFixedThreadPool(N_CONSUMERS);
//        int NUMBER_OF_POISON = N_CONSUMERS / 2; // the number of poison put to one thread
////        int NUMBER_OF_POISON_REMAIN = N_CONSUMERS % roots.length; // the number of poison put to the remaining thread
//        File POISON = new File("");
//        BlockingQueue<File> queue = new LinkedBlockingQueue<>(BOUND);
//        FileFilter filter = file -> true;
//        //Create file crawler threads and let them start
//        for (int i = 0; i < N_CONSUMERS / 2; i++) {
//            executor.execute(new FileCrawlerProducer(queue, filter, roots[i], POISON, NUMBER_OF_POISON));
//        }
//
//
//
//        //Start the Indexer threads in the thread pool
//        for (int i = 0; i < N_CONSUMERS / 2; i++) {
//            Future<ArrayList<File>> future = executor.submit(new FileCrawlerConsumer(queue, POISON, filename));
//            futureArrayList.add(future);
//        }

        ExecutorService executor = Executors.newFixedThreadPool( N_CONSUMERS + 15);
        int NUMBER_OF_POISON = N_CONSUMERS / roots.length; // the number of poison put to one thread
        int NUMBER_OF_POISON_REMAIN = N_CONSUMERS % roots.length; // the number of poison put to the remaining thread
        File POISON = new File("");
        BlockingQueue<File> queue = new LinkedBlockingQueue<>(BOUND);
        FileFilter filter = file -> true;
        //Create file crawler threads and let them start
        for (int i = 0; i < roots.length - 1; i++) {
            executor.execute(new FileCrawlerProducer(queue, filter, roots[i], POISON, NUMBER_OF_POISON));
        }

        executor.execute(new FileCrawlerProducer(queue, filter, roots[roots.length - 1], POISON, NUMBER_OF_POISON + NUMBER_OF_POISON_REMAIN));

        //Start the Indexer threads in the thread pool
        for (int i = 0; i < N_CONSUMERS; i++) {
            Future<ArrayList<File>> future = executor.submit(new FileCrawlerConsumer(queue, POISON, filename));
            futureArrayList.add(future);
        }


        executor.shutdown();
        while (!executor.isTerminated()) {
            executor.awaitTermination(100, TimeUnit.MILLISECONDS);
        }
        System.out.println("Finished all threads");

        return futureArrayList;
    }
}
