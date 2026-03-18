package Problem3;

import java.lang.reflect.Method;
import java.util.Collection;
import java.util.Collections;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicInteger;

public final class BrowserManager {
    private final static ThreadPoolExecutor pool =
            new ThreadPoolExecutor(0, 10, 60L, TimeUnit.SECONDS,
                    new SynchronousQueue<Runnable>());
//    private final ExecutorService pool = Executors.newFixedThreadPool(10);
    private final int numberOfTimes;
    private static AtomicInteger count = new AtomicInteger(); // count = 0
    static {
        pool.setRejectedExecutionHandler(
                new ThreadPoolExecutor.CallerRunsPolicy());
    }

    public BrowserManager(int n) {
        numberOfTimes = n;
    }

    public void perUser() {
        methodInvoker(numberOfTimes, "perProfile");
        pool.shutdown();
    }

    public void perProfile() {
        methodInvoker(numberOfTimes, "perTab");
    }

    public void perTab() {
        methodInvoker(numberOfTimes, "doSomething");
    }

    public void doSomething() {
        System.out.println(count.getAndIncrement());
    }

    public void methodInvoker(int n, final String method) {
        final BrowserManager manager = this;
        Callable<Object> callable = new Callable<Object>() {
            @Override public Object call() throws Exception {
                Method meth = manager.getClass().getMethod(method);
                return meth.invoke(manager);
            }
        };

        Collection<Callable<Object>> collection =
                Collections.nCopies(n, callable);
        try {
            Collection<Future<Object>> futures = pool.invokeAll(collection);
        } catch (InterruptedException e) {
            // Forward to handler
            Thread.currentThread().interrupt(); // Reset interrupted status
        }
        // ...
    }

    public static void main(String[] args) {
        BrowserManager manager = new BrowserManager(5);
        manager.perUser();
    }
}