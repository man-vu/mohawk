/**
 * @author Man
 * This file is created for BookWord class
 */

public class BookWord {
    // Word in text
    final private String text;

    // The number of occurrences of this word in the book
    private Integer count;

    /**
     * Getter for text
     *
     * @return
     */
    public String getText() {
        return text;
    }

    /**
     * Getter for count
     *
     * @return
     */
    public Integer getCount() {
        return count;
    }

    /**
     * Parameterized constructor for BookWord
     *
     * @param text
     */
    public BookWord(String text) {
        this.text = text;
        count = 1;
    }

    /**
     * Increment the word counter by 1
     */
    public void incrementCount() {
        count++;
    }

    /**
     * Check if two words are the same based on text
     *
     * @param o
     * @return
     */
    @Override
    public boolean equals(Object o) {
        if (o == null) return false;
        if (o instanceof BookWord) {
            BookWord word = (BookWord) o;
            return this.text.compareTo(word.text) == 0 ? true : false;
        }
        return false;
    }

    /**
     * hashCode for Book Word
     * This hashCode for String is taken from  https://stackoverflow.com/questions/2624192/good-hash-function-for-strings
     * With one modification that hash is 47 instead of 7, resulting in 11 for the fullest bucket
     * @return
     */
    @Override
    public int hashCode() {
        int hash = 47;
        for (int i = 0; i < text.length(); i++) {
            hash = hash * 31 + text.charAt(i);
        }

        return hash;
    }

    /**
     * Return string representation of an instance of BookWord including count and text
     *
     * @return
     */
    @Override
    public String toString() {
        return String.format("[%d occurrences of %s]", count, text);
    }
}
