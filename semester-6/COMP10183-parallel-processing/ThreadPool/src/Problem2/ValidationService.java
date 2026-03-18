package Problem2;

import java.util.concurrent.*;

public final class ValidationService {
    private final ExecutorService pool;

    public ValidationService(int poolSize) {
        pool = Executors.newFixedThreadPool(poolSize);
    }

    public void shutdown() {
        pool.shutdown();
    }

    public StringBuilder fieldAggregator(String... inputs)
            throws InterruptedException, ExecutionException {

        StringBuilder sb = new StringBuilder();
        // Stores the results
        Future<String>[] results = new Future[inputs.length];

        // Submits the tasks to thread pool
        for (int i = 0; i < inputs.length; i++) {
            results[i] = pool.submit(new ValidateInput<String>(inputs[i]));
        }

        for (int i = 0; i < inputs.length; i++) { // Aggregates the results
            sb.append(results[i].get());
        }
        return sb;
    }
}

final class ValidateInput<V> implements Callable<V> {
    private final V input;

    ValidateInput(V input) {
        this.input = input;
    }

    @Override
    public V call() throws Exception {
        // If validation fails, throw an exception here
        // Subtask
        return (V) new SanitizeInput<V>(input).sanitize();
    }
}

final class SanitizeInput<V> {
    private final V input;

    SanitizeInput(V input) {
        this.input = input;
    }

    public V sanitize() {
        return input;
    }
}
