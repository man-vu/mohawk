/**
 * Author: Man Vu
 * Statement of Authorship: This file has been created by Man Vu is not available to anyone
 *
 * This class is created to be passed by reference and used for recursive counting
 *
 **/

 public class Counter {
     // DEFAULT counter to 0
    private int counter = 0;

    /**
     * Increase the counter by one
     */
    public void increment() {
        counter++;
    }

    /**
     * Get counter
     * @return
     */
    public int getCounter() {
        return counter;
    }
}
