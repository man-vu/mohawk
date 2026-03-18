public class Customer {
    // Number of items
    private final int nItems;

    /**
     * Constructor for this customer
     * @param nItems
     */
    public Customer(int nItems) {
        this.nItems = nItems;
    }

    /**
     * This method calculates serving time for each customer
     * @return
     */
    public int calculateServeTime() {
        return 45 + 5 * nItems;
    }

    /**
     * ToString representation of this class
     * @return
     */
    @Override
    public String toString() {
        return String.format("[%d,(%d s)]", nItems, calculateServeTime());
    }
}
