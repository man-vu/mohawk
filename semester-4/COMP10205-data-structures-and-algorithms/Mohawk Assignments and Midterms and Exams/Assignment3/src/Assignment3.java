import java.io.File;
import java.io.FileNotFoundException;
import java.util.*;

/**
 * @author Man
 * <p>
 * Discussion of the results of all three techniques used in Part A and performance of these
 * Results:
 * <p>
 * Execution completed  [Time = 4293850 us/ 4293 ms / 4 s]
 * [Method 1] Number of misspelled words using the contains method of ArrayList: 3296
 * <p>
 * Execution completed  [Time = 20490 us/ 20 ms / 0 s]
 * [Method 2] Number of misspelled words using binarySearch method of the Collections: 3296
 * <p>
 * Execution completed  [Time = 10466 us/ 10 ms / 0 s]
 * [Method 3] Number of misspelled words using the SimpleHashSet dictionary: 3296
 * <p>
 * The justification for this difference is that the searching for N strings takes O(N^2) because ArrayList.contains runs in O(n)
 * while binarySearch takes O(NlogN) as every search takes O(logn),
 * and HashSet Lookup takes O(N) due to the fact that each lookup runs in O(1)
 *
 * Ratio of Hash to Linear = 410
 * Ratio of Hash to Binary = 1.96
 */

public class Assignment3 {
    public final static String NOVEL_FILE_NAME = "src/TheLordOfTheRings.txt";
    public final static String DICTIONARY_FILE_NAME = "src/US.txt";
    public final static Integer CUT_OFF_DISTANCE = 42;
    public final static Integer K_MOST_FREQUENT_WORD = 10;
    public final static Integer EXACT_NUMBER_FREQUENCY_LOOKUP = 64;
    public final static String[] CHARACTER_NAMES = {"frodo", "sam", "bilbo", "gandalf", "boromir", "aragorn", "legolas", "gollum", "pippin", "merry",
            "gimli", "sauron", "saruman", "faramir", "denethor", "treebeard", "elrond", "galadriel", "ring"
    };

    /**
     * Read from novel file into Arraylist and HashSet
     * @param dictionaryAL
     * @param dictionaryHS
     */
    private static void readFromDictionary(ArrayList<BookWord> dictionaryAL, SimpleHashSet<BookWord> dictionaryHS) {
        try {
            Scanner fin = new Scanner(new File(DICTIONARY_FILE_NAME));
            fin.useDelimiter("\\s|\"|\\(|\\)|\\.|\\,|\\?|\\!|\\_|\\-|\\:|\\;|\\n");

            while (fin.hasNext()) {
                String fileWord = fin.next().toLowerCase();
                if (fileWord.length() > 0) {
                    BookWord word = new BookWord(fileWord);

                    dictionaryAL.add(word);
                    dictionaryHS.insert(word);
                }
            }
            fin.close();
        } catch (FileNotFoundException e) {
            System.out.println("Exception caught: " + e.getMessage());
        }

        System.out.printf("The numbers of words in the dictionary in ArrayList and HashSet are: %d and %d respectively\n", dictionaryAL.size(), dictionaryHS.size());
    }

    /**
     * Read from novel file into ArrayList and wordsOfInterest
     * @param words
     * @param wordsOfInterest
     * @return
     */
    private static int readFromNovel(ArrayList<BookWord> words, ArrayList<WordOfInterest> wordsOfInterest) {
        int wordCount = 0;

        try {
            Scanner fin = new Scanner(new File(NOVEL_FILE_NAME));
            fin.useDelimiter("\\s|\"|\\(|\\)|\\.|\\,|\\?|\\!|\\_|\\-|\\:|\\;|\\n");

            while (fin.hasNext()) {
                String fileWord = fin.next().toLowerCase();
                if (fileWord.length() > 0) {
                    BookWord word = new BookWord(fileWord);

                    if (!words.contains(word)) {
                        words.add(word);
                    } else {
                        words.get(words.indexOf(word)).incrementCount();
                    }
                    wordCount++;

                    if (Arrays.asList(CHARACTER_NAMES).contains(fileWord)) {
                        int index = wordsOfInterest.indexOf(new WordOfInterest(fileWord));
                        if (index == -1)
                            wordsOfInterest.add(new WordOfInterest(fileWord, wordCount));
                        else
                            wordsOfInterest.get(index).insertPosition(wordCount);
                    }
                }
            }
            fin.close();
        } catch (FileNotFoundException e) {
            System.out.println("Exception caught: " + e.getMessage());
        }

        System.out.printf("The number of unique words and non-distinct words in the novel using ArrayList are: %d and %d\n", words.size(), wordCount);

        return wordCount;
    }

    /**
     * Optimized solution: O(N + K), N - the number of positions of the word Ring, K - the number of positions of characters
     * @param wordOfRing
     * @param characterList
     * @param wordCount
     */
    private static void partBOptimized(WordOfInterest wordOfRing, ArrayList<WordOfInterest> characterList, int wordCount) {
        Integer[] bookPositions = new Integer[wordCount + 1];

        long startTime = System.nanoTime();

        // Use mnemonic technique to assign the number of RING occurrences within the proximity of CUTOFF distance
        for (Integer position : wordOfRing.getPositions()) {
            for (int i = position - CUT_OFF_DISTANCE; i <= position + CUT_OFF_DISTANCE; i++) {
                // Prevent IndexOutOfBounds exception for lower bound
                if (i < 0) i = 0;

                    // Prevent IndexOutOfBounds exception for upper bound
                else if (i > wordCount) break;

                // Increment the proximity value by one only when it has already been initialized
                bookPositions[i] = bookPositions[i] == null ? 1 : bookPositions[i] + 1;
            }
        }

        long stopTime = System.nanoTime();

        // Iterate over all positions of all characters and add the proximity at each position to character.closeness
        for (WordOfInterest wordOfInterest : characterList) {
            for (Integer position : wordOfInterest.getPositions()) {
                if (bookPositions[position] != null) {
                    wordOfInterest.incrementClosenessBy(bookPositions[position]);
                }
            }
        }



        // Sort characters by proximity values
        Collections.sort(characterList, (a, b) -> {
            double compareValue = (b.calculateProximity() - a.calculateProximity());
            return (int) (compareValue < 0 ? Math.floor(compareValue) : Math.ceil(compareValue));
        });

        // Print characters in descending order of proximity value
        for (WordOfInterest character : characterList) {
            System.out.printf("[%s, %d] Close to Ring %d Closeness Factor %.4f\n",
                    character.getWord(),
                    character.getPositions().size(),
                    character.getCloseness(),
                    1.0 * character.getCloseness() / character.getPositions().size());
        }

        // END TIMED EXECUTION
        printExecutionTime(startTime, stopTime);
    }

    /**
     * This method answers part A
     *
     * @param bookWordsArrayList
     * @param dictionaryArrayList
     * @param dictionaryHashSet
     */
    private static void partA(ArrayList<BookWord> bookWordsArrayList, ArrayList<BookWord> dictionaryArrayList, SimpleHashSet<BookWord> dictionaryHashSet) {
        //        Sort the ArrayList dictionary by length of word first and then alphabetically
        Collections.sort(dictionaryArrayList, new Comparator<BookWord>() {
            @Override
            public int compare(BookWord o1, BookWord o2) {
                if (o1.getText().length() != o2.getText().length()) {
                    return o1.getText().length() - o2.getText().length(); //overflow impossible since lengths are non-negative
                }
                return o1.getText().compareTo(o2.getText());
            }
        });

        //        1. Use the contains method of ArrayList to find matches.
        Method1(bookWordsArrayList, dictionaryArrayList);


        //        2. Use the binarySearch method of the Collections class (Collections.binarySearch) to search the ArrayList dictionary. Supply a Lambda expression for the binary search of the Dictionary
        Method2(bookWordsArrayList, dictionaryArrayList);

        //         3. Use the SimpleHashSet dictionary and the contains method provided
        Method3(bookWordsArrayList, dictionaryHashSet);

        //        Top 10 most frequent words and counts using Collections.sort
        Collections.sort(bookWordsArrayList, new Comparator<BookWord>() {
            @Override
            public int compare(BookWord o1, BookWord o2) {
                return o1.getCount() != o2.getCount() ?
                        o2.getCount().compareTo(o1.getCount()) :
                        o1.getText().compareTo(o2.getText());
            }
        });

        // Most Frequent Words
        System.out.printf("\nTop %d most frequent words include: \n", K_MOST_FREQUENT_WORD);
        for (int i = 0; i < K_MOST_FREQUENT_WORD; i++) {
            System.out.println(bookWordsArrayList.get(i).toString());
        }

        // Words that occur 64 times in the novel
        System.out.printf("\nWords that occur %d times in the book include: \n", EXACT_NUMBER_FREQUENCY_LOOKUP);

        for (BookWord word: bookWordsArrayList) {
            if (word.getCount() < EXACT_NUMBER_FREQUENCY_LOOKUP) break;
            if (word.getCount() == EXACT_NUMBER_FREQUENCY_LOOKUP) {
                System.out.println(word.toString());
            }
        }

        System.out.println();
    }

    /**
     * This method uses the SimpleHashSet dictionary and the contains method provided
     *
     * @param bookWordsArrayList
     * @param dictionaryHashSet
     */
    private static void Method3(ArrayList<BookWord> bookWordsArrayList, SimpleHashSet<BookWord> dictionaryHashSet) {
        int wordsNotInDictionaryCount = 0;

        long startTime = System.nanoTime();

        for (BookWord word : bookWordsArrayList) {
            if (!dictionaryHashSet.contains(word)) {
                wordsNotInDictionaryCount++;
            }
        }

        long stopTime = System.nanoTime();

        // END TIMED EXECUTION
        printExecutionTime(startTime, stopTime);

        System.out.println("[Method 3] Number of misspelled words using the SimpleHashSet dictionary: " + wordsNotInDictionaryCount);
    }

    /**
     * This method uses binarySearch method of the Collections class to search the ArrayList dictionary
     *
     * @param bookWordsArrayList
     * @param dictionaryArrayList
     */
    private static void Method2(ArrayList<BookWord> bookWordsArrayList, ArrayList<BookWord> dictionaryArrayList) {
        int wordsNotInDictionaryCount = 0;

        long startTime = System.nanoTime();

        for (BookWord word : bookWordsArrayList) {
            int compareResult = Collections.binarySearch(dictionaryArrayList, word, new Comparator<BookWord>() {
                @Override
                public int compare(BookWord o1, BookWord o2) {
                    return o1.getText().length() != o2.getText().length() ? o1.getText().length() - o2.getText().length() : o1.getText().compareTo(o2.getText());
                }
            });
            if (compareResult < 0) {
                wordsNotInDictionaryCount++;
            }
        }

        long stopTime = System.nanoTime();

        // END TIMED EXECUTION
        printExecutionTime(startTime, stopTime);

        System.out.println("[Method 2] Number of misspelled words using binarySearch method of the Collections: " + wordsNotInDictionaryCount);
    }

    /**
     * This method uses the contains method of ArrayList to find matches
     *
     * @param bookWordsArrayList
     * @param dictionaryArrayList
     */
    private static void Method1(ArrayList<BookWord> bookWordsArrayList, ArrayList<BookWord> dictionaryArrayList) {
        int wordsNotInDictionaryCount = 0;

        long startTime = System.nanoTime();

        for (BookWord word : bookWordsArrayList) {
            if (!dictionaryArrayList.contains(word)) {
                wordsNotInDictionaryCount++;
            }
        }

        long stopTime = System.nanoTime();
        printExecutionTime(startTime, stopTime);

        System.out.println("[Method 1] Number of misspelled words using the contains method of ArrayList: " + wordsNotInDictionaryCount);
    }

    /**
     * Refactored method for printing execution time
     * @param startTime
     * @param stopTime
     */
    private static void printExecutionTime(long startTime, long stopTime) {
        // END TIMED EXECUTION
        System.out.print("\nExecution completed ");
        System.out.printf(" [Time = %d us/ %d ms / %d s]\n",
                (stopTime - startTime) / 1000,
                (stopTime - startTime) / 1000000,
                (stopTime - startTime) / 1000000000);
    }

    public static void main(String[] args) {
        ArrayList<WordOfInterest> wordsOfInterest = new ArrayList<>();
        ArrayList<BookWord> novelAL = new ArrayList<>();
        ArrayList<BookWord> dictionaryAL = new ArrayList<>();
        SimpleHashSet<BookWord> dictionaryHS = new SimpleHashSet<>();

//        // Reading input file for ArrayList and HashSet
        int wordCount = readFromNovel(novelAL, wordsOfInterest);
        readFromDictionary(dictionaryAL, dictionaryHS);

        // Confirm that the percentage of empty buckets is < 10%
        System.out.printf("Number of empty buckets in the Hashset for dictionary: %d (%.2f %%)\n", dictionaryHS.getNumberofEmptyBuckets(), (double) (dictionaryHS.getNumberofEmptyBuckets() * 100) / dictionaryHS.buckets.length);
        System.out.println("Number of elements in the fullest bucket = " + dictionaryHS.getLargestBucketSize());


//        // Answer part A
        partA(novelAL, dictionaryAL, dictionaryHS);
//
//
        WordOfInterest wordOfRing = wordsOfInterest.get(wordsOfInterest.indexOf(new WordOfInterest("ring")));
        wordsOfInterest.remove(new WordOfInterest("ring"));
//
//        // Answer part B
        partBOptimized(wordOfRing, wordsOfInterest, wordCount);
    }
}
