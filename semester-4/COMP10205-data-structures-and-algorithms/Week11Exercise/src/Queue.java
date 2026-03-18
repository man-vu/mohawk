public class Queue<T> {
    class Node<T> {
        T value;
        Node<T> next;

        Node(T e, Node n) {
            value = e;
            next = n;
        }
    }

    Node<T> first;
    Node<T> last;
    int count;

    public void enqueue(T e) {
        if (first == null) {
            first = new Node(e, null);
            last = first;
        } else {
            last.next = new Node(e, null);
            last = last.next;
        }
        count++;
    }

    public T dequeue() throws IllegalStateException {
        if (first != null) {
            T temp = first.value;
            first = first.next;
            count--;
            return temp;
        }

        throw new IllegalStateException("Queue is Empty");
    }

    public int length() {
        return count;
    }

    public T peek() {
        return first.value;
    }

    public boolean isEmpty() {
        return first == null;
    }

    @Override
    public String toString() {
        String text = "[";
        Node current = first;
        while (current != null) {
            text += current.value;
            if (current.next != null) text += ",";
            current = current.next;
        }
        return text + "]";
    }
}
