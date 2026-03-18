import java.util.Arrays;
import java.util.Random;

/* Comp10205 - Sorting Assignment

 Some of the sort code from courseWare textbook - Copyright, All rights reserved.
 Additional code added by C. Mark Yendt in May 2014 August 2019
 ADD Your Authorship and answers to Questions here :

 * Author: Man Vu
 * Statement of Authorship: This file has been created by Man Vu is not available to anyone
 * (1)
 *
 Comparison for array size of 30

     Number of compares for Quicksort        =   151 | Time =     771200 ns | Basic Step = 5107.3 ns
     Number of compares for Selection Sort   =   435 | Time =      31700 ns | Basic Step =   72.9 ns
     Number of compares for Insertion Sort   =   232 | Time =      36000 ns | Basic Step =  155.2 ns
     Number of compares for Mergesort        =   112 | Time =      62100 ns | Basic Step =  554.5 ns
     Number of compares for Bubblesort       =   435 | Time =      40200 ns | Basic Step =   92.4 ns
     Time required for Arrays.sort        =     322700 ns

     Comparison for array size of 300

     Number of compares for Quicksort      =  2690 | Time =     268700 ns | Basic Step =   99.9 ns
     Number of compares for Selection Sort = 44850 | Time =    1124700 ns | Basic Step =   25.1 ns
     Number of compares for Insertion Sort = 23166 | Time =    1228800 ns | Basic Step =   53.0 ns
     Number of compares for Mergesort      =  2097 | Time =     351300 ns | Basic Step =  167.5 ns
     Number of compares for Bubblesort     = 44850 | Time =    1523200 ns | Basic Step =   34.0 ns
     Time required for Arrays.sort        =      84400 ns

     Comparison for array size of 30000

     Number of compares for Quicksort       = 528569 | Time =   64555400 ns | Basic Step =  122.1 ns
     Number of compares for Selection Sort  = 449985000 | Time = 7624444600 ns | Basic Step =   16.9 ns
     Number of compares for Insertion Sort  = 225260557 | Time = 4996087000 ns | Basic Step =   22.2 ns
     Number of compares for Mergesort       = 408498 | Time =   36623400 ns | Basic Step =   89.7 ns
     Number of compares for Bubblesort      = 449985000 | Time = 21855087800 ns | Basic Step =   48.6 ns
     Time required for Arrays.sort        =   31284200 ns
 *
 * (6)
 * 6.1 The types of sorting algorithm have been identified in the summary comment of their methods
 * 6.2 When the input size is 30, the ranking order of sorting algorithms from the fastest to slowest is Selection, Insertion, Bubblesort, Mergesort, Quicksort
 * 6.3 When the input size is 30,000, the ranking order of sorting algorithms from the fastest to slowest is Mergesort, Quicksort, Insertion, Selection, Bubblesort
 * 6.4
 *                 Average
 * Bubblesort       O(N^2)
 * Selection        O(N^2)
 * Insertion        O(N^2)
 * Mergesort        O(NlogN)
 * Quicksort        O(NlogN)
 *
 * Yes, the Big O notation lines up with my results for 30,000 elements.

 * Assuming that the number of comparisons is T and N is input size, for Selection Sort and Bubble Sort, we always have
 *
 * T = N * (N-1)/2
 *
 * It is immediately clear from the report that the number of compares Selection Sort and Bubble Sort make when
 * input size is 300 and 30,000 has satisfied the equation above.
 * Thus, the big O notation for these two sorting algorithms is consistent with their input size
 *
 * For Insertion Sort, T must satisfy this compound inequality
 *
 * N - 1 <= T <= N*(N-1)/2
 *
 * The equal "=" sign happens in the first inequality only when insertion sort runs into best-case scenarios
 * The equal "=" sign happens in the second inequality only when insertion sort runs into worst-case scenarios
 *
 * However, because elements of the input array are automatically generated, this often ends up in average-case scenarios and
 * the number of compares is approximately N*(N-1)/4 which is in O(N^2) class (provable using the formal definition of big O).
 * It is immediately clear from the report that the number of compares of Insertion Sort when
 * input size is 300 and 30,000 is approximately close to formula above.
 * Thus, the big O notation for Insertion Sort lines up with their input size.
 *
 * In regard to MergeSort, the number of compares never exceeds f(N) = NlogN - 2^(logN) + 1 = NlogN - N + 1, as in The Art of
 * Computer Programming by Donald Knuth. It is clear that f(N) is in time complexity class O(NlogN), proved by using the
 * formal definition of big O notation.
 *
 * Looking at the (1), we can clearly see that 2097 < 2169 and 408498 < 416181.
 * Thus, the big O notation for Merge Sort lines up with their input size.
 *
 * As for Quicksort, the number of compares it makes is nowhere close to N*(N-1)/2 as Bubblesort, Insertion and Selection sort do,
 * and it is much closer to N*log(N) because this is average-case scenario.
 * Thus, the big O notation for Quicksort lines up with their input size.
 *
 * 6.5 Selection sort has the best performance of the basic step.
 * However, it does not have any impact on my selection of the fastest algorithm when sorting an array of 30,000 elements.
 * This is because while Selection sort has the best performance of the basic operation, the number of compares
 * grows in quadratic times with the input size, resulting in the overall slowness of the algorithm.
 *
 * 6.6 The results of the standard Arrays.sort method resemble Quicksort the most and is even quicker than
 * the implementation of Quicksort in this assignment

 _________________________________________________

*/



public class Assignment2 {
    /**
     * The swap method swaps the contents of two elements in an int array.
     *
     * @param array containing the two elements.
     * @param a     The subscript of the first element.
     * @param b     The subscript of the second element.
     */
    private static void swap(int[] array, int a, int b) {
        int temp;

        temp = array[a];
        array[a] = array[b];
        array[b] = temp;
    }

    /**
     * The Quick sort - manages first call
     *
     * @param array an unsorted array that will be sorted upon method completion
     * @return
     */
    public static int aSort(int array[]) {
        Counter compareCounter = new Counter();
        doASort(array, 0, array.length - 1, compareCounter);
        return compareCounter.getCounter();
    }

    /**
     * The doASort method uses the Quicksort algorithm to sort
     *
     * @param array The array to sort.
     * @param start The starting subscript of the list to sort
     * @param end   The ending subscript of the list to sort
     */
    private static void doASort(int array[], int start, int end, Counter compareCounter) {
        int pivotPoint;

        if (start < end) {
            // Get the pivot point.
            pivotPoint = part(array, start, end, compareCounter);
            // Note - only one +/=
            // Sort the first sub list.
            doASort(array, start, pivotPoint - 1, compareCounter);

            // Sort the second sub list.
            doASort(array, pivotPoint + 1, end, compareCounter);
        }
    }

    /**
     * The partition method selects a pivot value in an array and arranges the
     * array into two sub lists. All the values less than the pivot will be
     * stored in the left sub list and all the values greater than or equal to
     * the pivot will be stored in the right sub list.
     *
     * @param array The array to partition.
     * @param start The starting subscript of the area to partition.
     * @param end   The ending subscript of the area to partition.
     * @return The subscript of the pivot value.
     */
    private static int part(int array[], int start, int end, Counter compareCounter) {
        int pivotValue;    // To hold the pivot value
        int endOfLeftList; // Last element in the left sub list.
        int mid;           // To hold the mid-point subscript

        // see http://www.cs.cmu.edu/~fp/courses/15122-s11/lectures/08-qsort.pdf
        // for discussion of middle point
        // Find the subscript of the middle element.
        // This will be our pivot value.
        mid = (start + end) / 2;

        // Swap the middle element with the first element.
        // This moves the pivot value to the start of
        // the list.
        swap(array, start, mid);

        // Save the pivot value for comparisons.
        pivotValue = array[start];

        // For now, the end of the left sub list is
        // the first element.
        endOfLeftList = start;

        // Scan the entire list and move any values that
        // are less than the pivot value to the left
        // sub list.
        for (int scan = start + 1; scan <= end; scan++) {
            compareCounter.increment();
            if (array[scan] < pivotValue) {
                endOfLeftList++;
                swap(array, endOfLeftList, scan);
            }
        }

        // Move the pivot value to end of the
        // left sub list.
        swap(array, start, endOfLeftList);

        // Return the subscript of the pivot value.
        return endOfLeftList;
    }

    /**
     * An implementation of the Selection Sort Algorithm
     *
     * @param array an unsorted array that will be sorted upon method completion
     * @return
     */

    public static int bSort(int[] array) {
        int startScan;   // Starting position of the scan
        int index;       // To hold a subscript value
        int minIndex;    // Element with smallest value in the scan
        int minValue;    // The smallest value found in the scan
        int compares = 0; // Initialize the number of compares in this sort

        // The outer loop iterates once for each element in the
        // array. The startScan variable marks the position where
        // the scan should begin.
        for (startScan = 0; startScan < (array.length - 1); startScan++) {
            // Assume the first element in the scannable area
            // is the smallest value.
            minIndex = startScan;
            minValue = array[startScan];

            // Scan the array, starting at the 2nd element in
            // the scannable area. We are looking for the smallest
            // value in the scannable area.
            for (index = startScan + 1; index < array.length; index++) {
                compares++;
                if (array[index] < minValue) {
                    minValue = array[index];
                    minIndex = index;
                }
            }

            // Swap the element with the smallest value
            // with the first element in the scannable area.
            array[minIndex] = array[startScan];
            array[startScan] = minValue;
        }
        return compares;
    }

    /**
     * An implementation of the Insertion Sort algorithm
     *
     * @param array an unsorted array that will be sorted upon method completion
     */
    public static int cSort(int[] array) {
        int unsortedValue;  // The first unsorted value
        int scan;           // Used to scan the array
        int compares = 0;

        // The outer loop steps the index variable through
        // each subscript in the array, starting at 1. The portion of
        // the array containing element 0  by itself is already sorted.
        for (int index = 1; index < array.length; index++) {
            // The first element outside the sorted portion is
            // array[index]. Store the value of this element
            // in unsortedValue.
            unsortedValue = array[index];

            // Start scan at the subscript of the first element
            // outside the sorted part.
            scan = index;

            // Without this line, in best-case scenarios the number of compares is 0
            if (scan > 0 && array[scan - 1] <= unsortedValue) compares++;

            // Move the first element in the still unsorted part
            // into its proper position within the sorted part.
            while (scan > 0 && array[scan - 1] > unsortedValue) {
                compares++;
                array[scan] = array[scan - 1];
                scan--;
            }

            // Insert the unsorted value in its proper position
            // within the sorted subset.
            array[scan] = unsortedValue;
        }

        return compares;
    }


    /**
     * completes a Merge sort on an array
     *
     * @param array the unsorted elements - will be sorted on completion
     */
    public static int dSort(int array[]) {
        int length = array.length;
        Counter compareCounter = new Counter();
        doDSort(array, 0, length - 1, compareCounter);
        return compareCounter.getCounter();
    }

    /**
     * private recursive method that splits array until we start at array sizes of 1
     *
     * @param array       starting array
     * @param lowerIndex  lower bound of array to sort
     * @param higherIndex upper bound of array to sort
     */

    private static void doDSort(int[] array, int lowerIndex, int higherIndex, Counter compareCounter) {
        if (lowerIndex < higherIndex) {
            int middle = lowerIndex + (higherIndex - lowerIndex) / 2;
            // Below step sorts the left side of the array
            doDSort(array, lowerIndex, middle, compareCounter);
            // Below step sorts the right side of the array
            doDSort(array, middle + 1, higherIndex, compareCounter);
            // Now put both parts together
            part1(array, lowerIndex, middle, higherIndex, compareCounter);
        }
    }

    /**
     * Puts two smaller sorted arrays into one sorted array
     *
     * @param array       provided in two sorted parts (1,4,9,2,3,11)
     * @param lowerIndex  the location of the first index
     * @param middle      - the middle element
     * @param higherIndex - the upper bound of the sorted elements
     */
    private static void part1(int[] array, int lowerIndex, int middle, int higherIndex, Counter compareCounter) {

        int[] mArray = new int[higherIndex - lowerIndex + 1];
        for (int i = lowerIndex; i <= higherIndex; i++) {
            mArray[i - lowerIndex] = array[i];
        }
        // Part A - from lowerIndex to middle
        // Part B - from middle + 1 to higherIndex
        int partAIndex = lowerIndex;
        int partBIndex = middle + 1;
        int m = lowerIndex;
        while (partAIndex <= middle && partBIndex <= higherIndex) {
            compareCounter.increment();
            // Place items back into Array in order
            // Select the lowestest of the two elements
            if (mArray[partAIndex - lowerIndex] <= mArray[partBIndex - lowerIndex]) {
                array[m] = mArray[partAIndex - lowerIndex];
                partAIndex++;
            } else {
                array[m] = mArray[partBIndex - lowerIndex];
                partBIndex++;
            }
            m++;
        }
        // Copy the remainder of PartA array (if required)
        while (partAIndex <= middle) {
            array[m] = mArray[partAIndex - lowerIndex];
            m++;
            partAIndex++;
        }
    }

    /**
     * Sorting using the Bubble Sort algorithm
     *
     * @param array an unsorted array that will be sorted upon method completion
     */
    public static int eSort(int[] array) {
        int lastPos;     // Position of last element to compare
        int index;       // Index of an element to compare
        int compares = 0;

        // The outer loop positions lastPos at the last element
        // to compare during each pass through the array. Initially
        // lastPos is the index of the last element in the array.
        // During each iteration, it is decreased by one.
        for (lastPos = array.length - 1; lastPos >= 0; lastPos--) {
            // The inner loop steps through the array, comparing
            // each element with its neighbor. All of the elements
            // from index 0 thrugh lastPos are involved in the
            // comparison. If two elements are out of order, they
            // are swapped.
            for (index = 0; index <= lastPos - 1; index++) {
                compares++;
                // Compare an element with its neighbor.
                if (array[index] > array[index + 1]) {
                    // Swap the two elements.

                    swap(array, index, index + 1);
                }
            }
        }

        return compares;
    }

    final static int SMALL_SIZE = 30;
    final static int MEDIUM_SIZE = 300;
    final static int LARGE_SIZE = 30000;
    final static int NUMBER_OF_SORTING_ALGORITHMS_TO_BE_TESTED = 6;
    final static String [] SORTING_ALGORITHMS_NAMES = {
            "Quicksort", "Selection Sort", "Insertion Sort", "Mergesort", "Bubblesort", "Arrays.sort"};

    /**
     * Print an array to the Console
     *
     * @param A array to be printed
     */
    public static void printArray(int[] A) {
        for (int i = 0; i < A.length; i++) {
            System.out.printf("%5d ", A[i]);
        }
        System.out.println();
    }

    /**
     * This method calls to execute sorting algorithm based on sortOption passed in from setUpTest
     * @param sortOption
     * @param array
     * @return
     */
    public static int executeSorting(int sortOption, int [] array) {
        switch (sortOption) {
            case 1:
                return aSort(array);
            case 2:
                return bSort(array);
            case 3:
                return cSort(array);
            case 4:
                return dSort(array);
            case 5:
                return eSort(array);
            case 6:
                Arrays.sort(array);
                break;
            default:
                return 0;
        }
        return 0;
    }

    /**
     * This method generates array by randomizing values using the random generator passed in as a parameter
     * @param size
     * @param rand
     * @return
     */
    public static int [] generateArray(int size, Random rand) {
        int[] array = new int[size];

        for (int i = 0; i < size; i++) {
            array[i] = (int) (rand.nextDouble() * size);
        }

        return array;
    }

    /**
     * This method sets up and executes tests on the six sorting algorithms using the already generated array as a parameter
     * @param array
     */
    public static void setUpTest(int [] array) {
        int[] tempArray;

        System.out.printf("\nComparison for array size of %d\n\n", array.length);

        for (int i = 1; i <= NUMBER_OF_SORTING_ALGORITHMS_TO_BE_TESTED; i++) {
            tempArray = Arrays.copyOf(array, array.length);
            long startTime1 = System.nanoTime();
            long compares1 = executeSorting(i, tempArray);
            long elapsedTime1 = System.nanoTime() - startTime1;

            if (i != 6)
                System.out.printf("Number of compares for %s = %5d | Time = %10d ns | Basic Step = %6.1f ns\n", SORTING_ALGORITHMS_NAMES[i-1], compares1, elapsedTime1, (double) elapsedTime1 / compares1);
            else
                System.out.printf("                 Time required for Arrays.sort = %10d ns\n", elapsedTime1);
        }
    }

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        System.out.printf("Assignment#2 Sorting and Performance Analysis\n");
        System.out.printf("Completed by Man Vu\n");

        // Initialize random generator
        Random rand = new Random(0xAABBCCDD);

        // Call methods to set up and execute tests
        setUpTest(generateArray(SMALL_SIZE, rand));
        setUpTest(generateArray(MEDIUM_SIZE, rand));
        setUpTest(generateArray(LARGE_SIZE, rand));
    }
}