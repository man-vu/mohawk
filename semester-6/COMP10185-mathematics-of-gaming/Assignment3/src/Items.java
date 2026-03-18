import java.util.Objects;

public class Items {
    int weight;
    int value;
    private int luck;
    String name;

    public Items(int weight, int value, String name) {
        this.weight = weight;
        this.value = value;
        this.name = name;
    }

    public Items(int weight, int value, String name, int luck) {
        this.weight = weight;
        this.value = value;
        this.name = name;
        this.setLuck(luck);
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Items items = (Items) o;
        return weight == items.weight &&
                value == items.value &&
                Objects.equals(name, items.name);
    }

    @Override
    public int hashCode() {
        return Objects.hash(weight, value, name);
    }

    public int getLuck() {
        return luck;
    }

    public void setLuck(int luck) {
        this.luck = luck;
    }
}
