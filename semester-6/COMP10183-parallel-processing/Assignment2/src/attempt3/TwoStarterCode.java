package attempt3;

import javafx.application.Application;
import javafx.application.Platform;
import javafx.scene.Scene;
import javafx.scene.canvas.Canvas;
import javafx.scene.canvas.GraphicsContext;
import javafx.scene.layout.Pane;
import javafx.scene.paint.Color;
import javafx.scene.shape.Rectangle;
import javafx.stage.Stage;
import java.util.ArrayList;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.LinkedBlockingQueue;

public class TwoStarterCode extends Application {
    // Size of the canvas for the Mandelbrot set
    private static final int CANVAS_WIDTH = 740;
    private static final int CANVAS_HEIGHT = 605;
    // Left and right border
    private static final int X_OFFSET = 25;
    // Top and Bottom border
    private static final int Y_OFFSET = 25;
    // Values for the Mandelbro set
    private static double MANDELBROT_RE_MIN = -2;
    private static double MANDELBROT_RE_MAX = 1;
    private static double MANDELBROT_IM_MIN = -1.2;
    private static double MANDELBROT_IM_MAX = 1.2;
    private static Canvas canvas;
    private static final int BOUND = 1000;

    private final static int numberOfWorkers = 7;
    private static ConcurrentHashMap<Rectangle, Color> hashMap;

    @Override
    public void start(Stage primaryStage) {
        if (numberOfWorkers < 2) {
            System.out.println("Number of workers cannot be < 2");
            return;
        }

        Pane fractalRootPane = new Pane();
        canvas = new Canvas(CANVAS_WIDTH, CANVAS_HEIGHT);
        hashMap = new ConcurrentHashMap<>();
        ArrayList<Thread> workers = new ArrayList<>();
        BlockingQueue<PointInfo> queue = new LinkedBlockingQueue<>(BOUND);



        workers.add(new Thread(new Producer(queue)));

        long startTime = System.nanoTime();

        for (int i = 1; i < numberOfWorkers; i++) {
            workers.add(new Thread(new Consumer(queue)));
        }

        for (int i = 0; i < numberOfWorkers; i++) {
            workers.get(i).start();
        }

        for (int i = 0; i < numberOfWorkers; i++) {
            try {
                workers.get(i).join();
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }

        long endTime = System.nanoTime();

        System.out.println("Time taken = " + (endTime - startTime) / 1000000 + " ms");

        GraphicsContext ctx = canvas.getGraphicsContext2D();

        updateUI(ctx);

        fractalRootPane.getChildren().add(canvas);

        Scene scene = new Scene(fractalRootPane, CANVAS_WIDTH + 2 * X_OFFSET, CANVAS_HEIGHT + 2 * Y_OFFSET);
        scene.setFill(Color.BLACK);
        primaryStage.setTitle("Mandelbrot Set");
        primaryStage.setScene(scene);
        primaryStage.show();
    }

    private void updateUI(GraphicsContext ctx) {
        Platform.runLater(() -> {
            hashMap.entrySet().forEach(e -> {
                Rectangle r = e.getKey();
                Color c = e.getValue();
                ctx.setFill(c);
                ctx.fillRect(r.getX(), r.getY(), r.getWidth(), r.getHeight());
            });
        });
    }

    /**
     * Checks the convergence of a coordinate (c, ci) The convergence factor
     * determines the color of the point.
     */
    private int checkConvergence(double ci, double c, int convergenceSteps) {
        double z = 0;
        double zi = 0;
        for (int i = 0; i < convergenceSteps; i++) {
            double ziT = 2 * (z * zi);
            double zT = z * z - (zi * zi);
            z = zT + c;
            zi = ziT + ci;

            if (z * z + zi * zi >= 4.0) {
                return i;
            }
        }
        return convergenceSteps;
    }

    public static void main(String[] args) {
        launch(args);
    }

    class Producer implements Runnable {
        BlockingQueue<PointInfo> queue;
        private final PointInfo POISON = new PointInfo(-1, -1, -1, -1);

        public Producer(BlockingQueue<PointInfo> queue) {
            this.queue = queue;
        }

        @Override
        public void run() {
            try {
                double precision = Math.max((MANDELBROT_RE_MAX - MANDELBROT_RE_MIN) / CANVAS_WIDTH, (MANDELBROT_IM_MAX - MANDELBROT_IM_MIN) / CANVAS_HEIGHT);
                for (double c = MANDELBROT_RE_MIN, xR = 0; xR < CANVAS_WIDTH; c = c + precision, xR++) {
                    for (double ci = MANDELBROT_IM_MIN, yR = 0; yR < CANVAS_HEIGHT; ci = ci + precision, yR++) {
                        PointInfo pI = new PointInfo(c, ci, xR, yR);
                        try {
                            queue.put(pI);
                        } catch (InterruptedException e) {
                            e.printStackTrace();
                        }
                    }
                }
            } finally {
                while (true) {
                    try {
                        for (int i = 0; i < numberOfWorkers - 1; i++)
                            queue.put(POISON);
                        break;
                    } catch (InterruptedException e) {
                        //...
                    }
                }
            }
        }
    }

    class Consumer implements Runnable {
        private final BlockingQueue<PointInfo> queue;
        private final PointInfo POISON = new PointInfo(-1, -1, -1, -1);
        private static final int convergenceSteps = 50;

        Consumer(BlockingQueue<PointInfo> queue) {
            this.queue = queue;
        }

        @Override
        public void run() {
            try {
                while (true) {
                    PointInfo take = queue.take();

                    if (take.equals(POISON)) {
                        break;
                    }

                    calculate(take.getCi(), take.getC(), take.getX(), take.getY(), convergenceSteps);
                }

            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        }

        private void calculate(double ci, double c, double xR, double yR, int convergenceSteps) {
            double convergenceValue = checkConvergence(ci, c, convergenceSteps);
            double t1 = convergenceValue / convergenceSteps;
            double c1 = Math.min(255 * 2 * t1, 255);
            double c2 = Math.max(255 * (2 * t1 - 1), 0);

            Color resultColor;
            if (convergenceValue != convergenceSteps) {
                resultColor = Color.color(c2 / 255.0, c1 / 255.0, c2 / 255.0);
            } else {
                resultColor = Color.PURPLE;
            }

            Rectangle rect = new Rectangle(xR, yR, 1, 1);
            hashMap.put(rect, resultColor);
        }
    }
}