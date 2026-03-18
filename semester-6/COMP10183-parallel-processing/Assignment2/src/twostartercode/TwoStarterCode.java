/*
Original Code from:
http://www.hameister.org/JavaFX_MandelbrotSet.html

COMP 10183 Parallel Processing, Assignment Two, 2018
Take this sample program and convert it to a multi threaded structure.

 */
package twostartercode;

import javafx.application.Application;
import javafx.scene.Scene;
import javafx.scene.canvas.Canvas;
import javafx.scene.canvas.GraphicsContext;
import javafx.scene.layout.Pane;
import javafx.scene.paint.Color;
import javafx.stage.Stage;

public class TwoStarterCode extends Application {
    // Size of the canvas for the Mandelbrot set
    private static final int CANVAS_WIDTH = 700;
    private static final int CANVAS_HEIGHT = 600;
    // Left and right border
    private static final int X_OFFSET = 25;
    // Top and Bottom border
    private static final int Y_OFFSET = 25;
    // Values for the Mandelbro set
    private static double MANDELBROT_RE_MIN = -2;
    private static double MANDELBROT_RE_MAX = 1;
    private static double MANDELBROT_IM_MIN = -1.2;
    private static double MANDELBROT_IM_MAX = 1.2;

    private int numberOfWorkers = 3;

    private double precision;

    @Override
    public void start(Stage primaryStage) {
        this.precision = Math.max((MANDELBROT_RE_MAX - MANDELBROT_RE_MIN) / CANVAS_WIDTH, (MANDELBROT_IM_MAX - MANDELBROT_IM_MIN) / CANVAS_HEIGHT);

        Pane fractalRootPane = new Pane();
        Canvas canvas = new Canvas(CANVAS_WIDTH, CANVAS_HEIGHT);

        paintSet(canvas.getGraphicsContext2D(),
                MANDELBROT_RE_MIN,
                MANDELBROT_RE_MAX,
                MANDELBROT_IM_MIN,
                MANDELBROT_IM_MAX);

        fractalRootPane.getChildren().add(canvas);

        Scene scene = new Scene(fractalRootPane, CANVAS_WIDTH + 2 * X_OFFSET, CANVAS_HEIGHT + 2 * Y_OFFSET);
        scene.setFill(Color.BLACK);
        primaryStage.setTitle("Mandelbrot Set");
        primaryStage.setScene(scene);
        primaryStage.show();
    }

    private void paintSet(GraphicsContext ctx, double reMin, double reMax, double imMin, double imMax) {
        PainterThread[] threads = new PainterThread[numberOfWorkers];
        Painter painter = new Painter(ctx, reMin, reMax, imMin, imMax);
        for (int i = 0; i < numberOfWorkers; i++) {
            int startRow;
            int endRow;

            startRow = i * (CANVAS_HEIGHT / numberOfWorkers);
            endRow = (i + 1) * (CANVAS_HEIGHT / numberOfWorkers) - 1;

            threads[i] = new PainterThread(painter, startRow, endRow);
        }

        for (int i = 0; i < numberOfWorkers; i++) {
            threads[i].run();
        }
    }

    public static void main(String[] args) {
        launch(args);
    }

    class PainterThread implements Runnable {
        Painter painter;
        int startRow;
        int endRow;
        int startColumn;
        int endColumn;
        double c;
        double ci;

        public PainterThread(Painter painter, int startRow, int endRow) {
            this.painter = painter;
            this.startRow = startRow;
            this.endRow = endRow;
            this.startColumn = 0;
            this.endColumn = CANVAS_WIDTH;
            this.c = MANDELBROT_RE_MIN + (precision * startRow);
            this.ci = MANDELBROT_IM_MIN + (precision * startRow);
        }


        @Override
        public void run() {
            try {
                painter.paintSet(startRow, endRow, startColumn, endColumn, c, ci);
            } finally {
                threadFinished(); // Make sure this is called when the thread finishes for any reason.
            }

        }
    }

    private synchronized void threadFinished() {

    }

    static class Painter {
        GraphicsContext ctx;
        double reMin, reMax, imMin, imMax;
        final int convergenceSteps = 50;
        double precision;


        public Painter(GraphicsContext ctx, double reMin, double reMax, double imMin, double imMax) {
            this.ctx = ctx;
            this.reMin = reMin;
            this.reMax = reMax;
            this.imMin = imMin;
            this.imMax = imMin;
            this.precision = Math.max((reMax - reMin) / CANVAS_WIDTH, (imMax - imMin) / CANVAS_HEIGHT);
        }

        private void paintSet(int startRow, int endRow, int startColumn, int endColumn, final double cMin, final double ciMin) {
            System.out.println("startRow = " + startRow);
            for (double c = cMin, xR = startColumn; xR < endColumn; c += precision, xR++) {
//                System.out.println("xR = " + xR);
                for (double ci = ciMin, yR = startRow; yR < endRow; ci += precision, yR++) {
                    double convergenceValue = checkConvergence(ci, c, convergenceSteps);
                    double t1 = convergenceValue / convergenceSteps;
                    double c1 = Math.min(255 * 2 * t1, 255);
                    double c2 = Math.max(255 * (2 * t1 - 1), 0);

                    if (convergenceValue != convergenceSteps) {
                        ctx.setFill(Color.color(c2 / 255.0, c1 / 255.0, c2 / 255.0));
                    } else {
                        ctx.setFill(Color.PURPLE); // Convergence Color
                    }
                    ctx.fillRect(xR, yR, 1, 1);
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
    }
}