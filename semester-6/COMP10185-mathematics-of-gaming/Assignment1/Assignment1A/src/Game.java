import java.util.Random;

public class Game {
    Door doors[];

    int numDoors;
    int contestantChoice;
    int winningDoorNumber;

    public int getRandomNumber(int low, int high) {
        Random r = new Random();
        int result = r.nextInt(high-low) + low;

        return result;
    }

    public Game(int numDoors) {
        // Represent a state where all the doors are closed and one is chosen at random to be the winner

        this.numDoors = numDoors;
        doors = new Door[numDoors];

        winningDoorNumber = getRandomNumber(0, numDoors);

        for (int i = 0; i < numDoors; i++) {
            doors[i] = new Door();
        }
    }

    public boolean simulate(boolean toSwitch) {
        // Represent a state where one of the doors is chosen at random representing the contestant's choice
        contestantChoice = getRandomNumber(0 ,numDoors);

        for (int i = 0; i < doors.length; i++) {
            if (i == winningDoorNumber || i == contestantChoice) {
                continue;
            } else {
                doors[i].setOpened(true);
            }
        }

        // Represent a state where all the doors except the chosen door and 1 other at are open

        if (toSwitch) {
            if (contestantChoice != winningDoorNumber) {
                return true;
            }
        } else {
            if (contestantChoice == winningDoorNumber) {
                return true;
            }
        }

        return false;
    }
}
