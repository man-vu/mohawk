import java.util.ArrayList;

public class MemoItem {
    public int value;
    ArrayList<Items> list;
    private int luck;

    public MemoItem() {
        value = 0;
        list = new ArrayList<>();
    }

    public MemoItem(int v, ArrayList l) {
        value = v;
        list = l;
    }

    @Override
    public String toString() {
        String result = "";
        for (Items i : list)
            result += "[" + i.name + "]\t";

        return String.format("Value: %f\t\tContents: %s\n", value, result);
    }

    public int getLuck() {
        return luck;
    }

    public void setLuck(int luck) {
        this.luck = luck;
    }
}
