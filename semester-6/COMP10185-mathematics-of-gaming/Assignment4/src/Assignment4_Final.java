import java.util.ArrayList;
import java.util.Random;

public class Assignment4_Final {
    public static final Vertex[] LOCATIONS = {
            new Vertex(0, "Abattoir Asylum"),
            new Vertex(1, "The Ancient City of Aurora"),
            new Vertex(2, "The Astral Plane"),
            new Vertex(3, "Barren Peaks of Tahjliera"),
            new Vertex(4, "Barrik's Keep"),
            new Vertex(5, "The City of Salburg"),
            new Vertex(6, "D'Morian's Lands"),
            new Vertex(7, "Daichaal"),
            new Vertex(8, "Darkhaven"),
            new Vertex(9, "Dragon's Pass")};


    static boolean nextPermutation(ArrayList<Integer> vertices) {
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


    static Pathway getCurrentPathway(Edge[][] graph, int originalSource, ArrayList<Integer> vertices) {
        Pathway currentPath = new Pathway(0);

        int nextVertex = originalSource;
        Edge edge = new Edge(LOCATIONS[originalSource], null, 0);

        for (int vertex = 0; vertex < vertices.size(); vertex++) {
            int weight = graph[nextVertex][vertices.get(vertex)].weight;
            nextVertex = vertices.get(vertex);

            edge.setDest(LOCATIONS[nextVertex]);
            edge.weight = weight;

            // Add the edge to edgeList
            currentPath.addPath(edge);

            edge = new Edge(LOCATIONS[nextVertex], null, 0);
        }
        // Don't forget the last vertex to complete the Hamiltonian Cycle!
        edge.setDest(LOCATIONS[originalSource]);
        edge.weight = graph[edge.start.id][originalSource].weight;

        currentPath.addPath(edge);

        return currentPath;
    }

    public static int getRandom(int min, int max) {
        Random rand = new Random();
        return rand.nextInt((max - min) + 1) + min;
    }

    public static void createMobs() {
        for (int i = 0; i < LOCATIONS.length; i++) {
            LOCATIONS[i].containsMob = false;
        }

        int count = 0;

        while (count < 4) {
            int index = getRandom(0, 9);

            if (LOCATIONS[index].containsMob == false) {
                LOCATIONS[index].containsMob = true;
                count++;
            }
        }
    }

    static int getMobPathway(Pathway optimalPathway, Edge [][] graph) {
        createMobs();

        Pathway mobPathway = new Pathway(0);

        int count = 0;

        for (int i = 0; i < optimalPathway.edgeList.size() - 1; i++) {
            if (count == 4) {
                // Immediately return home
                int home = optimalPathway.edgeList.get(0).start.id;
                int current = mobPathway.edgeList.get(mobPathway.edgeList.size() - 1).getDest().id;
                mobPathway.addPath(graph[current][home]);
                break;
            }
            Edge edge = optimalPathway.edgeList.get(i);
            mobPathway.addPath(edge);
            if (edge.getDest().containsMob) {
                count++;
            }
        }

        return mobPathway.weight;
    }

    public static void main(String[] args) {
        int data[][] =
//                {
//                {0, 75, 151, 473, 180, 315, 145, 130, 134, 93},
//                {225, 0, 95, 152, 258, 157, 173, 158, 84, 156},
//                {143, 105, 0, 63, 212, 67, 88, 83, 4, 70},
//                {197, 146, 62, 0, 252, 118, 131, 120, 47, 110},
//                {339, 287, 207, 258, 0, 266, 277, 271, 193, 260},
//                {204, 157, 72, 117, 271, 0, 142, 129, 58, 125},
//                {217, 166, 93, 137, 277, 147, 0, 148, 73, 134},
//                {209, 154, 84, 127, 272, 133, 153, 0, 64, 132},
//                {134, 84, 4, 47, 193, 58, 73, 64, 0, 55},
//                {195, 151, 70, 114, 259, 133, 147, 127, 55, 0},
//        };

        { { 0, 4, 0, 0, 0, 0, 0, 8, 0 },
            { 4, 0, 8, 0, 0, 0, 0, 11, 0 },
            { 0, 8, 0, 7, 0, 4, 0, 0, 2 },
            { 0, 0, 7, 0, 9, 14, 0, 0, 0 },
            { 0, 0, 0, 9, 0, 10, 0, 0, 0 },
            { 0, 0, 4, 0, 10, 0, 2, 0, 0 },
            { 0, 0, 0, 14, 0, 2, 0, 1, 6 },
            { 8, 11, 0, 0, 0, 0, 1, 0, 7 },
            { 0, 0, 2, 0, 0, 0, 6, 7, 0 } };

        Edge graph[][] = new Edge[data.length][data[0].length];

        for (int i = 0; i < data.length; i++) {
            graph[i] = new Edge[data.length];

            for (int j = 0; j < data[0].length; j++) {
                graph[i][j] = new Edge(LOCATIONS[i], LOCATIONS[j], data[i][j]);
            }
        }

        Solutions naive = new Solutions();

        Pathway optimalPathway = naive.TSP_Naive(graph, 8);
        getMobPathway(optimalPathway, graph);

//        Pathway optimalSPT = naive.dijkstra(graph, 0);
        System.out.println("BFS");
        naive.BFS(graph, 4);
        System.out.println("DFS");
        naive.DFS(graph, 4);
    }
}
