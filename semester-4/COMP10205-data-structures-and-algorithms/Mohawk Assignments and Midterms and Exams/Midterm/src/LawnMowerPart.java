public class LawnMowerPart {
    final private String model;
    final private String revision;
    private String description;
    private double cost;
    private int quantity;

    public LawnMowerPart(String model, String revision, String description, double cost) {
        this.model = model;
        this.revision = revision;
        this.description = description;
        this.cost = cost;
        this.quantity = 0;
    }

    public LawnMowerPart(String model, String revision) {
        this.model = model;
        this.revision = revision;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        LawnMowerPart that = (LawnMowerPart) o;
        return model.equals(that.model) &&
                revision.equals(that.revision);
    }

    /**
     * @return
     */
    @Override
    public int hashCode() {
        final int prime = 31;
        int result = 1;

        result = result * prime + model.hashCode();
        result = result * prime + revision.hashCode();
        return result;
    }

    public double getCost() {
        return cost;
    }

    public int getQuantity() {
        return quantity;
    }

    public void incrementQuantity(int quantity) {
        this.quantity += quantity;
    }
}
