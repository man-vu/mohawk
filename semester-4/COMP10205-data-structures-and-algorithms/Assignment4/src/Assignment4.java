import java.io.File;
import java.io.FileNotFoundException;
import java.util.*;

/**
 * @author Man
 * Discussion about the performance of LinkedList and ArrayList
 * <p>
 * Execution time required to add 18756 String elements to a Linked List = 1590563 us
 * Execution time required to add 18756 String elements to a Array List = 4545220 us
 * Execution time required to remove 9378 String elements from a Linked List = 124473 us
 * Execution time required to remove 9378 String elements from a Array List = 172774 us
 * Execution time required to add random 19 Integer elements to a Linked List = 124 us
 * Execution time required to add random 19 Integer elements to an Array List = 244 us
 * Execution time required to remove random 19 Integer elements from a Linked List = 97 us
 * Execution time required to remove random 19 Integer elements from a Array List = 64 us
 * <p>
 * 1. There is a significant difference in the performance of the SortedLinkedList and ArrayList when adding items.
 * This is attributed to the fact that inserting 1 element into a sorted array list runs in O(NlogN) because sort() is
 * expensive, whereas inserting 1 element into a sorted linked list takes O(N) because it has to find a proper position to insert.
 * Applying binary search to find a proper position when inserting an element into a linked list is impossible due to its
 * slow access. Thus, inserting N elements into a sorted array list takes O(N^2 * logN * logN), while the sorted linked list runs in O(N^2).
 * <p>
 *
 * 2. Theoretically, there is a significant difference in the performance of the SortedLinkedList and ArrayList when deleting items from the
 * front of a linked list and an array list because of the fact that deleting the first element of a linked list runs in
 * O(1), while inserting one element into an array list takes O(N) because it has to shifted all of the remaining elements to the left by 1.
 * Therefore, deleting N elements from a linked list from the head would take O(N) while it takes an array list O(N^2) to do the same thing
 *
 * However, in practice, Linked List suffers from cache inefficiency. Nodes of a linked list are not necessarily allocated contiguously like
 * elements in array, which greatly increases the amount of required time to access the following node.
 *
 * CPU cache, in reality, does two things:
 * 1. Caching recently used memory
 * 2. Prefetch - predicting which memory is going to be used in future.
 *
 * For example, in the case of an array, CPU cache will prefetch NEIGHBOURING memory addresses into L1, L2 or L3 cache which it thinks that
 * they may be used in the near future. Conversely, due to the fact that nodes of a linked list are not placed contiguously, it's impossible to prefetch all memory addresses
 * between two nodes into L1, L2 and L3. This is because RAM is a lot bigger than CPU cache.
 *
 * One example is that if the first node of a linked list is at memory location 0x40000000 and the second node is at 0xFFFFFFFF, it's impossible to prefetch
 * everything in between into CPU cache because there are 0xFFFFFFFF - 0x40000000 = 3221225471 memory addresses, which no CPU cache can actually hold.
 * As such, every time, we need to move to the second node, CPU must wait several hundred cycles for the data to become
 * available (Cache miss). This is not true in the case of arrays where neighboring elements are already loaded into L1, L2 or L3.
 *
 *
 * However, this latency advantage of array can be overwhelmed if too many random-insertions or random-deletions are to be done, causing these operations
 * to be slower than on linked list
 *
 * <p>
 * 3. Based on the results of this assignment, SortedLinkedList would be a better option to use when a sorted collection is required and when working with large-sized class and structure, whereas
 * ArrayList would be a better choice when working with small elements.
 */


public class Assignment4 {
    public static void main(String[] args) {
        SortedLinkedList<String> linkedList = new SortedLinkedList<>();
        ArrayList<String> arrayList = new ArrayList<>();

        int count = 0;

        long startTime = System.nanoTime();

        // Read in all boxes sizes and quantities for shipping of Car Parts
        try {
            Scanner reader = new Scanner(new File("src/bnames.txt"));
            while (reader.hasNext()) {
                String name = reader.nextLine();
                linkedList.add(name);
                count++;
            }
            reader.close();
        } catch (FileNotFoundException ex) {
            System.out.println("File not Found");
        }

        long stopTime = System.nanoTime();

        System.out.printf("Execution time required to add %d String elements to a Linked List = %d us\n", count, (stopTime - startTime) / 1000);

        startTime = System.nanoTime();

        // Read in all boxes sizes and quantities for shipping of Car Parts
        try {
            Scanner reader = new Scanner(new File("src/bnames.txt"));
            while (reader.hasNext()) {
                String name = reader.nextLine();
                arrayList.add(name);
                Collections.sort(arrayList, new Comparator<String>() {
                    @Override
                    public int compare(String o1, String o2) {
                        return o1.compareTo(o2);
                    }
                });
            }
            reader.close();
        } catch (FileNotFoundException ex) {
            System.out.println("File not Found");
        }

        stopTime = System.nanoTime();

        System.out.printf("Execution time required to add %d String elements to a Array List = %d us\n", count, (stopTime - startTime) / 1000);

        int deleteCount = count / 2;

        // Generate an arraylist of random names by shuffling the array list
        ArrayList<String> randomArray = new ArrayList<>();
        for (int i = 0; i < deleteCount ;i ++) {
            randomArray.add(arrayList.get(i));
        }

        Collections.shuffle(randomArray);


        startTime = System.nanoTime();

        for (int i = 0; i < deleteCount; i++) {
            linkedList.remove(randomArray.get(i));
        }

        stopTime = System.nanoTime();

        System.out.printf("Execution time required to remove %d String elements from a Linked List = %d us\n", count - linkedList.size(), (stopTime - startTime) / 1000);

        startTime = System.nanoTime();
        for (int i = 0; i < deleteCount; i++) {
            arrayList.remove(randomArray.get(i));
        }
        stopTime = System.nanoTime();

        System.out.printf("Execution time required to remove %d String elements from a Array List = %d us\n", count - arrayList.size(), (stopTime - startTime) / 1000);


        int[] array = new int[]{
                34, 21, 78, 53, 44, 27, 11, 99, 555, 413, 123, 59, 1, 92, 235, 351, 442, 855, 754
        };

        SortedLinkedList<Integer> integerSortedLinkedList = new SortedLinkedList<>();

        startTime = System.nanoTime();
        for (int i = 0; i < array.length; i++) {
            integerSortedLinkedList.add(array[i]);
        }
        stopTime = System.nanoTime();

        System.out.printf("Execution time required to add random %d Integer elements to a Linked List = %d us\n", array.length, (stopTime - startTime) / 1000);

        ArrayList<Integer> integerArrayList = new ArrayList<>();

        startTime = System.nanoTime();
        for (int i = 0; i < array.length; i++) {
            integerArrayList.add(array[i]);
            Collections.sort(integerArrayList);
        }
        stopTime = System.nanoTime();

        System.out.printf("Execution time required to add random %d Integer elements to an Array List = %d us\n", array.length, (stopTime - startTime) / 1000);

        startTime = System.nanoTime();
        for (int i = 0; i < array.length; i++) {
            integerSortedLinkedList.remove(array[i]);
        }
        stopTime = System.nanoTime();

        System.out.printf("Execution time required to remove random %d Integer elements from a Linked List = %d us\n", array.length, (stopTime - startTime) / 1000);

        startTime = System.nanoTime();
        for (int i = 0; i < array.length; i++) {
            integerArrayList.remove(integerArrayList.indexOf(array[i]));
        }
        stopTime = System.nanoTime();

        System.out.printf("Execution time required to remove random %d Integer elements from a Array List = %d us\n", array.length, (stopTime - startTime) / 1000);
    }
}
