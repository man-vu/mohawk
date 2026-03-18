import java.util.ArrayList;
import java.util.Random;

public class Assignment4 {
    public static final int LENGTH = 10;
    public static final int NUM_MOBS = 4;
    public static final String[] LOCATIONS = {"Abattoir Asylum",
            "The Ancient City of Aurora",
            "The Astral Plane",
            "Barren Peaks of Tahjliera",
            "Barrik's Keep",
            "The City of Salburg",
            "D'Morian's Lands",
            "Daichaal",
            "Darkhaven",
            "Dragon's Pass",};

    public static int getRandom(int min, int max) {
        Random rand = new Random();
        return rand.nextInt((max - min) + 1) + min;
    }

    public static ArrayList<Boolean> createMobs(int locations) {
        ArrayList<Boolean> mobs = new ArrayList<>();

        for (int i = 0; i < locations; i++) {
            mobs.add(false);
        }

        int count = 0;

        while (count < 4) {
            int index = getRandom(0, locations - 1);

            if (mobs.get(index) == false) {
                mobs.set(index, true);
                count++;
            }
        }

        return mobs;
    }

    public static int partB_1(int graph[][],
                              ArrayList<Boolean> mobs,
                              ArrayList<Integer> mobsPathway,
                              ArrayList<Integer> pathway,
                              ArrayList<Integer> vertices,
                              ArrayList<Integer> currentWeights) {
        int originalSource = pathway.get(0);
        int currentSource = pathway.get(0);
        int accumulatedWeight = 0;
        boolean mobExists = checkMob(currentSource, mobs);
        if (mobExists) {
            mobsPathway.add(currentSource);
        }

        for (int vertex = 0; vertex < pathway.size(); vertex++) {
            int weight = graph[currentSource][pathway.get(vertex)];
            accumulatedWeight += weight;
            currentSource = vertices.get(vertex);

            currentWeights.add(weight);
            mobExists = checkMob(currentSource, mobs);
            if (mobExists) {
                mobsPathway.add(currentSource);

                // Found all 4 quest mobs. Return to home city immediately
                if (mobs.size() == 4) {
                    accumulatedWeight += graph[currentSource][originalSource];
                    currentWeights.add(graph[currentSource][originalSource]);
                    break;
                }
            }
        }

        return accumulatedWeight;
    }

    public static int partB_2(int graph[][], int source) {
        ArrayList<Integer> vertices = new ArrayList<>();

        // store all vertices except source
        for (int vertex = 0; vertex < graph.length; vertex++) {
            if (vertex != source)
                vertices.add(vertex);
        }

        int minimumPath = Integer.MAX_VALUE;
        ArrayList<Integer> minimumPathway = new ArrayList<>();
        ArrayList<Integer> minimumWeights = new ArrayList<>();

        do {
            // store current path weight
            ArrayList<Boolean> mobs = createMobs(10);
            int accumulatedWeight = 0;
            ArrayList<Integer> currentPathway = new ArrayList<>();
            ArrayList<Integer> currentWeights = new ArrayList<>();
            ArrayList<Integer> mobLocations = new ArrayList<>();

            int k = source;
            currentPathway.add(source);
            boolean mobExists = checkMob(k, mobs);
            if (mobExists) {
                mobLocations.add(k);
            }


            for (int vertex = 0; vertex < vertices.size(); vertex++) {
                int weight = graph[k][vertices.get(vertex)];
                accumulatedWeight += weight;
                k = vertices.get(vertex);

                currentPathway.add(k);
                currentWeights.add(weight);
                mobExists = checkMob(k, mobs);
                if (mobExists) {
                    mobLocations.add(k);

                    // Found all 4 quest mobs. Return to home city immediately
                    if (mobLocations.size() == 4) {
                        accumulatedWeight += graph[k][source];
                        currentWeights.add(graph[k][source]);

                        if (accumulatedWeight < minimumPath) {
                            minimumPath = accumulatedWeight;
                            minimumPathway = currentPathway;
                            minimumWeights = currentWeights;
                        }
                        break;
                    }
                }
            }
        } while (nextPermutation(vertices));

        return minimumPath;
    }

    private static boolean checkMob(int k, ArrayList<Boolean> mobs) {
        return mobs.get(k);
//        if (mobs.get(k)) {
//            // Maintain the order of locations in mobs
//            mobs.set(k, null);
//            return true;
//        }
//        return false;
    }

    public static ArrayList<Integer> [] findOptimalPathway(int graph[][], int source) {
        ArrayList<Integer> vertices = new ArrayList<>();

        // store all vertices except source
        for (int vertex = 0; vertex < graph.length; vertex++) {
            if (vertex != source)
                vertices.add(vertex);
        }

        int minimumWeight = Integer.MAX_VALUE;
        ArrayList<Integer> minimumPathway = new ArrayList<>();
        ArrayList<Integer> minimumWeights = new ArrayList<>();

        do {
            // store current path weight
            int accumulatedWeight = 0;
            ArrayList<Integer> currentPathway = new ArrayList<>();
            ArrayList<Integer> currentWeights = new ArrayList<>();

            int k = source;
            currentPathway.add(source);

            for (int vertex = 0; vertex < vertices.size(); vertex++) {
                int weight = graph[k][vertices.get(vertex)];
                accumulatedWeight += weight;
                k = vertices.get(vertex);

                currentPathway.add(k);
                currentWeights.add(weight);
            }
            // Don't forget the last vertex to complete the Hamiltonian Cycle!
            accumulatedWeight += graph[k][source];
            currentWeights.add(graph[k][source]);

            if (minimumWeight > accumulatedWeight) {
                if (accumulatedWeight == 1336) {
                    printPath(currentPathway);
                }

                minimumWeight = accumulatedWeight;
                minimumPathway = currentPathway;
                minimumWeights = currentWeights;
            }

        } while (nextPermutation(vertices));

        printPath(minimumPathway);

        return new ArrayList[]{minimumPathway, minimumWeights};
    }

    private static void printPath(ArrayList<Integer> minimumPathway) {
        for (Integer i: minimumPathway) {
            System.out.println(LOCATIONS[i]);
        }
    }

    private static boolean nextPermutation(ArrayList<Integer> vertices) {
        if (vertices.size() <= 1)
            return false;

        int last = vertices.size() - 2;

        while (last >= 0) {
            if (vertices.get(last) < vertices.get(last + 1)) {
                break;
            }
            last--;
        }

        if (last < 0)
            return false;

        int nextGreater = vertices.size() - 1;

        for (int i = vertices.size() - 1; i > last; i--) {
            if (vertices.get(i) > vertices.get(last)) {
                nextGreater = i;
                break;
            }
        }

        vertices = swap(vertices, nextGreater, last);

        vertices = reverse(vertices, last + 1, vertices.size() - 1);

        return true;
    }

    private static ArrayList<Integer> reverse(ArrayList<Integer> vertices, int left, int right) {
        while (left < right) {
            int temp = vertices.get(left);
            vertices.set(left++, vertices.get(right));
            vertices.set(right--, temp);
        }

        return vertices;
    }

    private static ArrayList<Integer> swap(ArrayList<Integer> vertices, int nextGreater, int last) {
        int temp = vertices.get(nextGreater);
        vertices.set(nextGreater, vertices.get(last));
        vertices.set(last, temp);

        return vertices;
    }

    public static void main(String[] args)  {
        int graph[][] = {
                {0, 75, 151, 473, 180, 315, 145, 130, 134, 93},
                {225, 0, 95, 152, 258, 157, 173, 158, 84, 156},
                {143, 105, 0, 63, 212, 67, 88, 83, 4, 70},
                {197, 146, 62, 0, 252, 118, 131, 120, 47, 110},
                {339, 287, 207, 258, 0, 266, 277, 271, 193, 260},
                {204, 157, 72, 117, 271, 0, 142, 129, 58, 125},
                {217, 166, 93, 137, 277, 147, 0, 148, 73, 134},
                {209, 154, 84, 127, 272, 133, 153, 0, 64, 132},
                {134, 84, 4, 47, 193, 58, 73, 64, 0, 55},
                {195, 151, 70, 114, 259, 133, 147, 127, 55, 0},
        };
        int source = 8;


        var arrayLists = findOptimalPathway(graph, source);

    }
}
