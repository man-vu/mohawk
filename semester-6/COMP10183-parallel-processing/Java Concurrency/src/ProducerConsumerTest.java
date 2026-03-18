import java.util.concurrent.BlockingQueue;
import java.util.concurrent.LinkedBlockingQueue;

public class ProducerConsumerTest {

    public static void main(String[] args) {

        BlockingQueue<Integer> queue = new LinkedBlockingQueue<>(10);

        Integer poison = -1;
        new Thread(new Producer(queue, poison)).start();
        new Thread(new Producer(queue, poison)).start();

        new Thread(new Consumer(queue, poison)).start();
        new Thread(new Consumer(queue, poison)).start();

        System.out.println("end");
    }
}
