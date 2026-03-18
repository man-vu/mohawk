import java.io.File;
import java.io.FileNotFoundException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Scanner;

/**
 * The tree contains Cleo = true
 * The tree contains Mark = false
 * Time to build Hash Dictionary = 343646 us
 * Time to build Binary Tree Dictionary = 250477 us
 * There are 1029 generated words that are in the hash dictionary out of 2396160 (4-7) generated words (Time = 259402 us)
 * There are 1029 generated words that are in the hash dictionary out of 2396160 (4-7) generated words (Time = 662410 us)
 *
 *
 * The tree contains Cleo = true
 * The tree contains Mark = false
 * Time to build Hash Dictionary = 372699 us
 * Time to build Binary Tree Dictionary = 367912 us
 * There are 822 generated words that are in the hash dictionary out of 299520 generated words (Time = 102230 us)
 * There are 822 generated words that are in the hash dictionary out of 299520 generated words (Time = 99556 us)
 */

public class Main {
    public static ArrayList<String> buildTestWords
            (String characters, int minLength, int maxLength) {
        ArrayList<String> genWordList = new ArrayList<String>();
        Queue<String> wordlist = new Queue<>();
        int count = 0;
        wordlist.enqueue("");
        while (!wordlist.isEmpty()) {
            String current = wordlist.dequeue();
            if (current.length() >= minLength) {
                genWordList.add(current);
            }
            if (current.length() < maxLength) {
                for (char c : characters.toCharArray()) {
                    wordlist.enqueue(current + c);
                }
            }
        }
        return genWordList;
    }

    public static void main(String[] args) {
        MyBinaryTree<String> t = new MyBinaryTree<String>(Comparator.naturalOrder());
        t.add("Hilary");
        t.add("Benedict");
        t.add("Nasim");
        t.add("Jana");
        t.add("Anika");
        t.add("Brock");
        t.add("Yardley");
        t.add("Cleo");

        System.out.println(t.toString());

//        System.out.println("The tree contains Cleo = " + t.contains("Cleo"));
//        System.out.println("The tree contains Mark = " + t.contains("John"));
//
//
//        SimpleHashSet<String> hashDictionary = new SimpleHashSet<String>();
//        long startTime = System.nanoTime();
//        try {
//            Scanner fin = new Scanner(new File("src/US.txt"), "UTF-8");
//            while (fin.hasNext()) {
//                String w = fin.next().toLowerCase();
//                hashDictionary.insert(w);
//            }
//            fin.close();
//        } catch (FileNotFoundException e) {
//            System.out.println("Exception caught: " + e.getMessage());
//        }
//        System.out.printf("Time to build Hash Dictionary = %d us\n", (System.nanoTime() - startTime) / 1000);
//
//
//        MyBinaryTree<String> btDictionary = new MyBinaryTree<String>(Comparator.naturalOrder());
//
//        startTime = System.nanoTime();
//        int count = 0;
//        try {
//            Scanner fin = new Scanner(new File("src/US_Sort.txt"), "UTF-8");
//            while (fin.hasNext()) {
//                String w = fin.next().toLowerCase();
//                btDictionary.add(w);
//                count++;
//                System.out.println(count);
//            }
//            fin.close();
//        } catch (FileNotFoundException e) {
//            System.out.println("Exception caught: " + e.getMessage());
//        }
//        System.out.printf("Time to build Binary Tree Dictionary = %d us\n", (System.nanoTime() - startTime) / 1000);
//
//        ArrayList<String> testWords = buildTestWords("atsrieno", 3, 6);
//
//
//        startTime = System.nanoTime();
//
//        int hashCount = 0;
//        for (String s : testWords) {
//            if (hashDictionary.contains(s)) {
//                hashCount++;
//            }
//        }
//        System.out.printf("There are %d generated words that are in the hash dictionary out of %d generated words (Time = %d us)\n", hashCount, testWords.size(), (System.nanoTime() - startTime) / 1000);
//
//
//        startTime = System.nanoTime();
//
//        int btCount = 0;
//        for (String s : testWords) {
//            if (btDictionary.contains(s))
//                btCount++;
//        }
//        System.out.printf("There are %d generated words that are in the hash dictionary out of %d generated words (Time = %d us)\n", btCount, testWords.size(), (System.nanoTime() - startTime) / 1000);
//
//        System.out.println(btDictionary.maxDepth());
    }
}
