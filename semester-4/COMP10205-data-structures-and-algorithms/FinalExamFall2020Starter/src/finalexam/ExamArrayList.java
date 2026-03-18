package finalexam;

public class ExamArrayList<T> {
    // Constants for the default capacity and the resizing factor.
    private final int DEFAULT_CAPACITY = 10;
    private final int RESIZE_FACTOR = 2;

    // Private Fields
    private T[] list;  // The list
    private int count;   // Number of elements stored

    public ExamArrayList() {
        list = (T[]) new Object[DEFAULT_CAPACITY];
        count = 0;
    }

    public void add(T str) {
        add(count, str);  // Add to end
    }

    private void add(int index, T str) {
        if (index > count || index < 0)
            throw new IndexOutOfBoundsException();

        if (count == list.length)
            resize();
        list[count] = str;
        count++;
    }

    public boolean contains(T object) {
        for (int i = 0; i < count; i++)
            if (list[i].equals(object))
                return true;
        return false;
    }

    public int size() {
        return count;
    }

    private void resize() {
        int newLength = list.length * RESIZE_FACTOR;
        Object[] tempList = new Object[newLength];
        for (int index = 0; index < count; index++)
            tempList[index] = list[index];
        list = (T[]) tempList;
    }

    @Override
    public String toString() {
        String output = "[";
        for (int index = 0; index < count; index++) {
            output += list[index];
            if (index < count - 1)
                output += ",";
        }
        return output + "]";
    }
}