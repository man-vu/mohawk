/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.util.Arrays;
import java.util.Comparator;
import java.util.EnumMap;
import java.util.Map;

/**
 * @author Stephen Adams
 */
public class playGame {
    public static void main(String[] args) {
        double scores = 0;
        int over150 = 0, over200 = 0;
        int min = Integer.MAX_VALUE, max = Integer.MIN_VALUE;
        final int N = 10000;

        for (int x = 0; x < N; x++) {
            int score = new YahtzeeStrategy().play();
            scores += score;
            max = score > max ? score : max;
            min = score < min ? score : min;
            if (score > 200) over200++;
            else if (score > 150) over150++;
        }

        YahtzeeStrategy.gamesList.sort(Comparator.comparingInt(Yahtzee::getGameScore));

        int [] scoresRange = new int[1600];

        for (Yahtzee y: YahtzeeStrategy.gamesList) {
            int gameScore = y.getGameScore();

            gameScore = (gameScore / 10) * 10;
            scoresRange[gameScore]++;
        }

        int [] histogram = new int[1580 / 10];

        int count = 0;
        for (int score = 10; score <= 1580; score += 10) {
            histogram[count++] = scoresRange[score];
        }

        printHistogram(histogram);

        System.out.printf("Iterations: %d\t\t\tMin Score: %d\t\tMax Score: %d\t\tAverage Score: %.2f\nGames>150: %.2f%%\tGames>200: %.2f%%%n%n", N, min, max, ((double) scores / N), 100 * ((double) over150 / N), 100 * ((double) over200 / N));

    }

    private static void printHistogram(int[] array) {
        for (int range = 3; range < 30; range++) {
            String label = range * 10 + " : ";
            System.out.println(label + convertToStars(array[range]));
        }
    }

    private static String convertToStars(int num) {
        StringBuilder builder = new StringBuilder();
        for (int j = 0; j < num; j += 40) {
            builder.append('*');
        }
        return builder.toString();
    }
}
