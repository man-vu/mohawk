import java.util.ArrayList;

interface Matcher<T> {
    boolean match(T item);
}

public class MyLinkedList<T> implements Matcher<T> {
    private final class Node<T> {
        T value;
        Node<T> next;

        /**
         * Construct a node and connect to  next
         */
        Node(T val, Node<T> n) {
            value = val;
            next = n;
        }

        /***
         * Construct a node with no connection
         */
        Node(T val) {
            this(val, null);
        }

    }


    private Node<T> first; // list head
    private Node<T> last; // list last
    private int numberOfElements;

    public MyLinkedList() {
        first = null;
        last = null;
        numberOfElements = 0;
    }

    public boolean isEmpty() {
        return first == null;
    }

    public int size() {
        return numberOfElements;
    }

    public void add(T newItem) {
        if (isEmpty()) {// if the first is empty then make the new node first

            Node newNode = new Node(newItem, null);
            first = newNode;
            last = first;
        } else { // else add to the next.
            last.next = new Node(newItem, null);
            last = last.next;
        }
        numberOfElements++;
    }

    //Adding an object to a specificed position
    public void add(int index, T newItem) {
        if (index > numberOfElements)// if the index is greater than the current number of Elements
            index = numberOfElements;

        Node current = first;
        if (isEmpty() || index == 0) {//if the linkedList is empty or the index is 0, then add to the first
            first = new Node(newItem, first);
        } else { // add to the end of linkedList
            for (int i = 0; i < index - 1; i++) {
                current = current.next;
            }

            current.next = new Node(newItem, current.next);
        }
        numberOfElements++;
    }

    public boolean contains(T item) {
        return get(item) != -1;
    }

    // method to get the position of the node.
    public int get(T item) {
        Node<T> current = first;
        if (isEmpty())
            return -1;
        for (int i = 0; i < numberOfElements; i++) {
            if (current.value.equals(item)) {
                return i;
            }
            current = current.next;
        }
        return -1;
    }

    public Object remove(int index) { //9
        if (isEmpty())
            return null;

        if (index > numberOfElements)
            index = numberOfElements - 1;

        Node current = first;
        Object result = null;

        if (index == 0) {
            result = current.value;
            first = current.next;
        } else {
            for (int i = 0; i < index - 1; i++) {
                current = current.next;
            }
            result = current.next.value;
            current.next = current.next.next;
        }

        numberOfElements--;

        return result;
    }

    public void clear() {
        first = null;
    }

    // try this
    public void set(int index, T element) {

    }

    public ArrayList<T> toArrayList() {
        ArrayList<T> newArray = new ArrayList();
        // Node<T> current = first;
        for (Node<T> current = first; current != null; current = current.next) {
            newArray.add(current.value);
        }
        return newArray;
    }

    public String toString() {
        String s = "[";
        //Use current to walk down the linked list
        Node<T> current = first;
        while (current != null) {
            s += current.value;
            if (current != null)
                s += ",";
        }
        return s + "]";
    }

    @Override
    public boolean match(T item) {
        return false;
    }

    public MyLinkedList<T> findAll(Matcher<T> filter) {
        MyLinkedList<T> temp = new MyLinkedList<>();
        Node<T> current = first;
        if (first == null) {
            return null;
        } else {
            while (current != null) {
                if (filter.match(current.value)) {
                    temp.add(current.value);
                }
                current = current.next;
            }
        }
        return temp;
    }
}

// Add code to insert an element after 12 with a value of 55
// Add code to remove the element with a value of 99.

