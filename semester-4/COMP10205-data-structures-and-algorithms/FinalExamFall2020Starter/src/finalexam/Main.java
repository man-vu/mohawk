package finalexam;

import java.awt.geom.Point2D;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Scanner;

/**
 * Man Vu - 000801665
 */

public class Main {

    public static void main(String[] args) {

        // STARTER CODE - DO NOT MODIFY - MUST LEAVE this  AS IS
        // Populate the data structures for QUESTION#3 use the AllStudents ArrayList

        ArrayList<Student> allStudents = new ArrayList<Student>();
        ArrayList<Integer> lookupIDs = new ArrayList<Integer>();


        try {
            Scanner sin = new Scanner(new File("src/students.txt"));
            while (sin.hasNext()) {
                int id = sin.nextInt();
                String firstName = sin.next();
                String lastName = sin.next();

                // Uncomment once you have completed the Student Class
                allStudents.add(new Student(id, firstName, lastName));
            }
        } catch (Exception ex) {
            System.out.println("Exception reading file " + ex.getMessage());
            System.exit(-1);
        }


        try {
            Scanner sin = new Scanner(new File("src/lookup.txt"));
            while (sin.hasNext()) {
                lookupIDs.add(sin.nextInt());
            }

        } catch (Exception ex) {
            System.out.println("Exception reading file " + ex.getMessage());
            System.exit(-1);
        }
        System.out.println("Data read sucessfully");

        // YOUR CODE STARTS HERE for Question # 3

        // Q3_2
        ExamArrayList<Student> examArrayList = new ExamArrayList<>();
        ExamBTree<Student> examBTree = new ExamBTree<>((s1, s2) -> s1.getId() - s2.getId());

        long startTime = System.nanoTime();
        for (Student student : allStudents) {
            examArrayList.add(student);
        }
        long endTime = System.nanoTime();
        System.out.println("Time to construct a complete collection of ArrayList of Students = " + (endTime - startTime) / 1000 + " us");

        startTime = System.nanoTime();
        for (Student student : allStudents) {
            examBTree.add(student);
        }
        endTime = System.nanoTime();
        System.out.println("Time to construct a complete collection of BinaryTree of Students = " + (endTime - startTime) / 1000 + " us");

        // Q3_3
        int foundInArrayList = 0;
        int foundInBinaryTree = 0;

        startTime = System.nanoTime();
        for (Integer lookupID : lookupIDs) {
            if (examArrayList.contains(new Student(lookupID))) {
                foundInArrayList++;
            }
        }
        endTime = System.nanoTime();
        System.out.println("Time to perform lookups in ArrayList of Students = " + (endTime - startTime) / 1000 + " us");

        startTime = System.nanoTime();
        for (Integer lookupID : lookupIDs) {
            if (examBTree.contains(new Student(lookupID))) {
                foundInBinaryTree++;
            }
        }
        endTime = System.nanoTime();
        System.out.println("Time to perform lookups in BinaryTree of Students = " + (endTime - startTime) / 1000 + " us");

        System.out.println("Number of matches in ArrayList = " + foundInArrayList);
        System.out.println("Number of matches in BinaryTree = " + foundInBinaryTree);

        // Q3_4
        System.out.println("Maximum depth of binary tree = " + examBTree.maxDepth());

        // Q3_5
        System.out.println("This binary tree is balanced = " + examBTree.isBalanced());

        // Q3_8
        System.out.println("The lowest student #id in the binary tree is " + examBTree.minimum());

        // QUESTION # 4 Test Data

        ArrayList<Integer> c1a1 = new ArrayList<Integer>(Arrays.asList(1, 27, 9, 16, 16, 10000, 9));
        ArrayList<Integer> c1a2 = new ArrayList<Integer>(Arrays.asList(9, 1, 16, 10000, 27, 27));

        ArrayList<Integer> c2a1 = new ArrayList<Integer>(Arrays.asList(1, 4));
        ArrayList<Integer> c2a2 = new ArrayList<Integer>(Arrays.asList(4, 4));

        // ADD Code to confirm functionality of Question # 4


        // QUESTION # 5

        solveQuestion5();

    }

    // ANSWER TO QUESTION 4

    public static boolean hasSameValues(ArrayList<Integer> a1, ArrayList<Integer> a2) {
        // Flags
        // 0 - has never been set
        // 1 - has been set
        // 2 - has been set and then found
        int[] lookups = new int[10001];

        int distinctElements = 0;
        for (Integer integer : a1) {
            if (lookups[integer] == 0) {
                lookups[integer] = 1;
                distinctElements++;
            }
        }

        for (Integer integer : a2) {
            // set the value to found
            if (lookups[integer] == 1) {
                lookups[integer] = 2;
                distinctElements--;
            } else if (lookups[integer] == 0) {
                // If value is not in the lookup array, then return false
                return false;
            }
            // If found the value has been already marked found, do nothing
        }

        return distinctElements == 0 ? true : false;
    }

    // ANSWER TO QUESTION 5


    public static void solveQuestion5() {
        // Given in starting code
        Integer[] sample = {0, 0, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 1, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 1, 0};

        // Write code here to solve Question # 5
        ArrayList<Integer> a1 = new ArrayList<>((Arrays.asList(1, 27, 9, 16, 16, 10000, 9)));
        ArrayList<Integer> a2 = new ArrayList<>((Arrays.asList(1, 10000, 9, 16, 27, 27, 27)));

        long startTime = System.nanoTime();
        System.out.println("hasSameValues = " + hasSameValues(a1, a2));
        System.out.println(System.nanoTime() - startTime + " ns");

        assert hasSameValues(a1, a2) == true;

        startTime = System.nanoTime();
        a1 = new ArrayList<>((Arrays.asList(16, 1, 16, 1)));
        a2 = new ArrayList<>((Arrays.asList(16)));
        System.out.println("hasSameValues = " + hasSameValues(a1, a2));
        System.out.println(System.nanoTime() - startTime + " ns");
        assert hasSameValues(a1, a2) == false;

        a1 = new ArrayList<>((Arrays.asList(sample)));
        a2 = new ArrayList<>((Arrays.asList(1)));
        System.out.println("hasSameValues = " + hasSameValues(a1, a2));
        assert hasSameValues(a1, a2) == false;

        a2 = new ArrayList<>((Arrays.asList(0)));
        System.out.println("hasSameValues = " + hasSameValues(a1, a2));
        assert hasSameValues(a1, a2) == false;

        a2 = new ArrayList<>((Arrays.asList(1, 0)));
        System.out.println("hasSameValues = " + hasSameValues(a1, a2));
        assert hasSameValues(a1, a2) == true;

        a2 = new ArrayList<>((Arrays.asList(1, 0, 2)));
        System.out.println("hasSameValues = " + hasSameValues(a1, a2));
        assert hasSameValues(a1, a2) == false;
    }
}





