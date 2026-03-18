import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

public class TestDemo {
    private static final Lock lock = new ReentrantLock();

    public static void doSomething() {
        lock.lock();
        try {
            // ...
        } finally {
            lock.unlock();
        }
    }

    public static void main(String[] args) {
        doSomething();
    }
}
