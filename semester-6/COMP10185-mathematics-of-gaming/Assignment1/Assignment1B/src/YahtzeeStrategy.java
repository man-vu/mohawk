import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

public class YahtzeeStrategy {
    Yahtzee game = new Yahtzee();
    static ArrayList<Yahtzee> gamesList = new ArrayList<>();
    //System.out.println( game );

    // The basic structure of a turn is that you must roll the dice,
    // choose to score the hand or to reroll some/all of the dice.
    //
    // If scoring you must provide the decision making on what box to score.
    //
    // If rerolling you must provide the decision making on which dice to
    // reroll.
    //
    // You may score or reroll a second time after the first reroll.
    //
    // After the second reroll you must score or scratch (score a 0).


    // Used enumMap instead of boolean[] so I can use enums as indexes.
    // Keep track of which boxes I've already filled.
    Map<Yahtzee.Boxes, Boolean> boxFilled;

    boolean[] keep; // flag array of dice to keep
    int[] roll;  // current turn's dice state

    // EXAMPLE GAME PLAY
    // YOU SHOULD HEAVILY EDIT THIS LOGIC TO SUIT YOUR STRATEGY

    // Track what pattern matches are in the roll.
    Map<Yahtzee.Boxes, Boolean> thisRollHas;

    Yahtzee.Boxes bestCategory;
    int bestCategoryScore;

    public int play() {
        for (int turnNum = 1; turnNum <= 13; turnNum++) {
            //System.out.println( "Playing turn " + turnNum + ": ");
            boxFilled = game.getScoreState();
            keep = new boolean[5];
            roll = game.play();

            //System.out.println( "Turn " + turnNum + " Roll 1: " + Arrays.toString( roll ) );
            thisRollHas = game.has();

            calculateBestCategory(thisRollHas);
            if (bestCategoryScore >= 28) {
                if (bestCategory != null && game.setScore(bestCategory.name())) {
                    continue;
                }
            }

            // DO NOT SORT THE ROLL ARRAY - the order is significant!!
            // Since it is easier to reason with sorted arrays, we clone the
            // roll and work off a temporary copy.
            int[] tempRoll = roll.clone();
            Arrays.sort(tempRoll);

            // If we have a 3 of a kind or 4 of a kind, roll for yahtzee
            // otherwise roll all 5 dice
            if (thisRollHas.get(Yahtzee.Boxes.FK) || thisRollHas.get(Yahtzee.Boxes.TK)) {
                // if there is a 3 or 4 of a kind, the middle die is always
                // part of the pattern, keep any die that matches it
                for (int i = 0; i < roll.length; i++)
                    if (roll[i] == tempRoll[2]) keep[i] = true;
            } else {
                for (int i = 0; i < roll.length; i++)
                    keep[i] = false;
//                int [] rollAndFrequency = new int[7];
//
//                for (int i = 0; i < roll.length; i++) {
//                    rollAndFrequency[roll[i]]++;
//                }
//
//                for (int i = 1; i < rollAndFrequency.length; i++) {
//                    if (rollAndFrequency[i] == 2) {
//                        for (int j = 0; j < tempRoll.length; j++) {
//                            if (i == tempRoll[j]) {
//                                keep[j] = true;
//                                break;
//                            }
//                        }
//                    }
//                }
            }


            // START ROLL 2
            roll = game.play(keep);
            //System.out.println( "Turn " + turnNum + " Roll 2: " + Arrays.toString( roll ) );
            thisRollHas = game.has();



            calculateBestCategory(thisRollHas);
            if (bestCategoryScore >= 25) {
                if (bestCategory != null && game.setScore(bestCategory.name())) {
                    continue;
                }
            }

            // DO NOT SORT THE ROLL ARRAY - the order is significant!!
            // Since it is easier to reason with sorted arrays, we clone the
            // roll and work off a temporary copy.
            tempRoll = roll.clone();
            Arrays.sort(tempRoll);

            // If we have a 3 of a kind or 4 of a kind, roll for yahtzee
            // otherwise roll all 5 dice
            if (thisRollHas.get(Yahtzee.Boxes.FK) || thisRollHas.get(Yahtzee.Boxes.TK)) {
                // if there is a 3 or 4 of a kind, the middle die is always
                // part of the pattern, keep any die that matches it
                for (int i = 0; i < roll.length; i++)
                    if (roll[i] == tempRoll[2]) keep[i] = true;
            } else {
                for (int i = 0; i < roll.length; i++)
                    keep[i] = false;
            }


            // START ROLL 3
            roll = game.play(keep);
            //System.out.println( "Turn " + turnNum + " Roll 3: " + Arrays.toString( roll ) );
            thisRollHas = game.has();

            calculateBestCategory(thisRollHas);
            if (bestCategoryScore >= 50) {
                if (bestCategory != null && game.setScore(bestCategory.name())) {
                    continue;
                }
            }

            // MUST SCORE SOMETHING!!
            if (thisRollHas.get(Yahtzee.Boxes.FK) && !boxFilled.get(Yahtzee.Boxes.FK) ) {
                int faceFKNumber = getFaceFKNumber();

                if (!boxFilled.get(Yahtzee.Boxes.U6)) {
                    if (faceFKNumber == 6) {
                        if (game.setScore("U6")) {
                            continue;
                        }
                    }
                }
//                else if (!boxFilled.get(Yahtzee.Boxes.U5)) {
//                    if (faceFKNumber == 5) {
//                        if (game.setScore("U5")) {
//                            continue;
//                        }
//                    }
//                }
            }


            if (bestCategory != null && game.setScore(bestCategory.name())) {
                continue;
            } else {
                // score it anywhere
                boolean scored = false;
                scored = mustScore(scored);

                boolean scratched = false;
                if (!scored) {
                    scratched = scratch(scratched);
                }

                if (!scored && !scratched)
                    System.err.println("Invalid game state, can't score, can't scratch.");
            }


            //System.out.println( game );
        }

        gamesList.add(game);
        return game.getGameScore();
    }

    private int getFaceFKNumber() {
        int faceFKNumber = 0;

        int[] rollAndFrequency = new int[7];

        for (int i = 0; i < roll.length; i++) {
            rollAndFrequency[roll[i]]++;

            if (rollAndFrequency[roll[i]] >= 3) {
                faceFKNumber = roll[i];
            }
        }
        return faceFKNumber;
    }

    private boolean mustScore(boolean scored) {
        int highest = 0;
        for (Yahtzee.Boxes b : Yahtzee.Boxes.values()) {
            switch (b) {
                // yes, at this point I wish I hadn't used strings ...
                // but I can set priority by rearranging things
                case U1:
                    if (!boxFilled.get(b) && thisRollHas.get(b)) scored = game.setScore("U1");
                    break;
                case U2:
                    if (!boxFilled.get(b) && thisRollHas.get(b)) scored = game.setScore("U2");
                    break;
                case U3:
                    if (!boxFilled.get(b) && thisRollHas.get(b)) scored = game.setScore("U3");
                    break;
                case U4:
                    if (!boxFilled.get(b) && thisRollHas.get(b)) scored = game.setScore("U4");
                    break;
                case U5:
                    if (!boxFilled.get(b) && thisRollHas.get(b)) scored = game.setScore("U5");
                    break;
                case U6:
                    if (!boxFilled.get(b) && thisRollHas.get(b)) scored = game.setScore("U6");
                    break;
                case TK:
                    if (!boxFilled.get(b) && thisRollHas.get(b)) scored = game.setScore("TK");
                    break;
                case FH:
                    if (!boxFilled.get(b) && thisRollHas.get(b)) scored = game.setScore("FH");
                    break;
                case SS:
                    if (!boxFilled.get(b) && thisRollHas.get(b)) scored = game.setScore("SS");
                    break;
                case C:
                    if (!boxFilled.get(b) && thisRollHas.get(b)) scored = game.setScore("C");
                    break;
            }

            if (scored) {
                break;
            }
        }
        return scored;
    }

    private boolean scratch(boolean scratched) {
        for (Yahtzee.Boxes b : Yahtzee.Boxes.values()) {
            if (b == Yahtzee.Boxes.FK) {
                scratched = game.scratchBox(b);
            } else if (b == Yahtzee.Boxes.LS) {
                scratched = game.scratchBox(b);
            } else if (b == Yahtzee.Boxes.FH) {
                scratched = game.scratchBox(b);
            } else if (b == Yahtzee.Boxes.TK) {
                scratched = game.scratchBox(b);
            } else if (b == Yahtzee.Boxes.SS) {
                scratched = game.scratchBox(b);
            } else if (b == Yahtzee.Boxes.U1) {
                scratched = game.scratchBox(b);
            } else if (b == Yahtzee.Boxes.U2) {
                scratched = game.scratchBox(b);
            } else if (b == Yahtzee.Boxes.U3) {
                scratched = game.scratchBox(b);
            } else if (b == Yahtzee.Boxes.U4) {
                scratched = game.scratchBox(b);
            } else if (b == Yahtzee.Boxes.U5) {
                scratched = game.scratchBox(b);
            } else if (b == Yahtzee.Boxes.U6) {
                scratched = game.scratchBox(b);
            } else if (b == Yahtzee.Boxes.Y) {
                scratched = game.scratchBox(b);
            } else if (b == Yahtzee.Boxes.C) {
                scratched = game.scratchBox(b);
            }

            if (scratched) {
                break;
            }
        }
        return scratched;
    }

    private int getScore(Yahtzee.Boxes category) {
        String type = category.name();
        int score = 0;
        if (type.charAt(0) == 'U') {
            int face = Integer.parseInt(String.valueOf(type.charAt(1)));

            score = Arrays.stream(roll).filter(j -> face == j).map(j -> face).sum();
        } else {
            if (category == Yahtzee.Boxes.FH) {
                score = 25;
            } else if (category == Yahtzee.Boxes.SS) {
                score = 30;
            } else if (category == Yahtzee.Boxes.LS) {
                score = 40;
            } else if (category == Yahtzee.Boxes.Y) {
                score = 50;
            } else if (category == Yahtzee.Boxes.YB) {
                score = 100;
            } else {
                score = Arrays.stream(roll).sum();

                if (category == Yahtzee.Boxes.FK) {

                } else if (category == Yahtzee.Boxes.TK) {

                } else if (category == Yahtzee.Boxes.C) {

                }
            }
        }

        return score;
    }

    /**
     * Selects the highest scoring category
     */
    private void calculateBestCategory(Map<Yahtzee.Boxes, Boolean> thisRollHas) {
        Yahtzee.Boxes bestCat = null;
        int highestScore = 0;

        for (Map.Entry<Yahtzee.Boxes, Boolean> entry : thisRollHas.entrySet()) {
            Yahtzee.Boxes category = entry.getKey();
            boolean contains = entry.getValue();

            if (contains) {
                if (category == Yahtzee.Boxes.YB || category == Yahtzee.Boxes.Y) {
                    bestCategory = Yahtzee.Boxes.Y;
                    return;
                } else if (!boxFilled.get(category)) {
                    int score = getScore(category);

                    if (highestScore < score) {
                        highestScore = score;
                        bestCat = category;
                    }
                }

            }
        }

        bestCategory = bestCat;
        bestCategoryScore = highestScore;
    }

}