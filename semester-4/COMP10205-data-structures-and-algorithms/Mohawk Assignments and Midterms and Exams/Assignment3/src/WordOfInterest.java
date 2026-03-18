import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Objects;

/**
 * @author Man
 * This file is created for WordOfInterest class
 */

public class WordOfInterest {
    // Store text
    final private String word;

    // Store positions of this word
    private ArrayList<Integer> positions;

    // Store the closeness
    private Integer closeness;

    /**
     * Parameterized constructor for WordOfInterest
     * @param word
     */
    public WordOfInterest(String word) {
        this.word = word;
    }

    /**
     * Parameterized constructor for WordOfInterest
     * @param word
     */
    public WordOfInterest(String word, int position) {
        this.word = word;
        positions = new ArrayList<>();
        positions.add(position);
        closeness = 0;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        WordOfInterest that = (WordOfInterest) o;
        return Objects.equals(word, that.word);
    }


    /**
     * Copy Constructor for WordOfInterest
     * @param another
     */
    public WordOfInterest(WordOfInterest another) {
        this.word = another.word;
        this.positions = another.positions;
        this.closeness = another.closeness;
    }

    /**
     * Getter for word
     * @return
     */
    public String getWord() {
        return word;
    }


    /**
     * method to add a new position to the positions array
     * @param position
     */
    public void insertPosition(int position) {
        positions.add(position);
    }

    /**
     * Get the positions array
     * @return
     */
    public ArrayList<Integer> getPositions() {
        return positions;
    }

    /**
     * Get the closeness
     * @return
     */
    public Integer getCloseness() {
        return closeness;
    }

    /**
     * Increment closness by 1
     */
    public void incrementCloseness() {
        this.closeness++;
    }

    /**
     * Increment closness by x value
     * @param closeness
     */
    public void incrementClosenessBy(Integer closeness) {
        this.closeness += closeness;
    }

    /**
     * Calculate proximity
     * @return
     */
    public double calculateProximity() { return 1.0 * getCloseness() / positions.size() - 1.0; }
}
