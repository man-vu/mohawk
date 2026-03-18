package attempt2;

import javafx.application.Application;
import javafx.scene.Scene;
import javafx.scene.canvas.Canvas;
import javafx.scene.canvas.GraphicsContext;
import javafx.scene.layout.Pane;
import javafx.scene.paint.Color;
import javafx.scene.shape.Rectangle;
import javafx.stage.Stage;

import java.util.ArrayList;
import java.util.concurrent.ConcurrentHashMap;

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
    private static volatile Canvas canvas;

    private final static int numberOfWorkers = 2;
    private static ConcurrentHashMap<Rectangle, Color> hashMap;

    private final static Object lock = new Object();
//    BlockingQueue<>

    @Override
    public void start(Stage primaryStage) {
        Pane fractalRootPane = new Pane();
        canvas = new Canvas(CANVAS_WIDTH, CANVAS_HEIGHT);
        hashMap = new ConcurrentHashMap<>();
        ArrayList<Thread> workers = new ArrayList<>();

        for (int i = 0; i < numberOfWorkers; i++) {
            workers.add(new Thread(new CalculationThread()));
        }

        for (int i = 0; i < numberOfWorkers; i++) {
            workers.get(i).start();

            try {
                workers.get(i).join();
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }

        GraphicsContext ctx = canvas.getGraphicsContext2D();

        paintCanvas(ctx);

        fractalRootPane.getChildren().add(canvas);

        Scene scene = new Scene(fractalRootPane, CANVAS_WIDTH + 2 * X_OFFSET, CANVAS_HEIGHT + 2 * Y_OFFSET);
        scene.setFill(Color.BLACK);
        primaryStage.setTitle("Mandelbrot Set");
        primaryStage.setScene(scene);
        primaryStage.show();
    }

    private void paintCanvas(GraphicsContext ctx) {
        hashMap.entrySet().forEach(e -> {
            Rectangle r = e.getKey();
            Color c = e.getValue();
            ctx.setFill(c);
            ctx.fillRect(r.getX(), r.getY(), r.getWidth(), r.getHeight());
        });
    }

    private void paintSet() {
        double precision = Math.max((MANDELBROT_RE_MAX - MANDELBROT_RE_MIN) / CANVAS_WIDTH, (MANDELBROT_IM_MAX - MANDELBROT_IM_MIN) / CANVAS_HEIGHT);
        int convergenceSteps = 50;
        for (double c = MANDELBROT_RE_MIN, xR = 0; xR < CANVAS_WIDTH; c = c + precision, xR++) {
            for (double ci = MANDELBROT_IM_MIN, yR = 0; yR < CANVAS_HEIGHT; ci = ci + precision, yR++) {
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
                synchronized (lock) {
                    hashMap.put(rect, resultColor);
                    if (hashMap.size() > 447700) {
                        int a = 0;
                    }
                }

            }
        }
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

    class CalculationThread implements Runnable {
        @Override
        public void run() {
            paintSet();
        }
    }

    class Paint implements Runnable {

        @Override
        public void run() {

        }
    }
}