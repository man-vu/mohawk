import java.util.*;

public class Solutions {
    public static Pathway TSP_Naive(Edge graph[][], int originalSource) {
        ArrayList<Integer> vertices = new ArrayList<>();

        // store all vertices except source
        for (int vertex = 0; vertex < graph.length; vertex++) {
            if (vertex != originalSource)
                vertices.add(vertex);
        }

        Pathway minPath = new Pathway(Integer.MAX_VALUE);
        ArrayList<Integer> mobsWeights = new ArrayList<>();

        do {
            // store current path weight
            Pathway currentPath = Assignment4_Final.getCurrentPathway(graph, originalSource, vertices);

            // PART B
            mobsWeights.add(Assignment4_Final.getMobPathway(currentPath, graph));

            if (minPath.weight > currentPath.weight) {
                minPath = currentPath;
            }
        } while (Assignment4_Final.nextPermutation(vertices));

        minPath.printPath();

        int max = mobsWeights.get(0);
        int min = mobsWeights.get(0);
        int total = 0;

        for (int i = 0; i < mobsWeights.size(); i++) {
            if (mobsWeights.get(i) > max) {
                max = mobsWeights.get(i);
            } else if (mobsWeights.get(i) < min) {
                min = mobsWeights.get(i);
            }
            total += mobsWeights.get(i);
        }

        System.out.println("Min = " + min);
        System.out.println("Max = " + max);
        System.out.println("Average = " + total / mobsWeights.size());

        return minPath;
    }
//    public static Pathway TSP_Held_Karp(Edge graph[][], int originalSource) {
//
//    }

    public static Pathway dijkstra(Edge graph[][], int source) {
        Pathway minPath = new Pathway(Integer.MAX_VALUE);

        // Preparation: Create 3 parallel arrays
        int N = graph[0].length;
        int[] parents = new int[N]; // parent nodes
        int[] shortestDistances = new int[graph.length]; // array of shortest distances,
        boolean[] spt = new boolean[graph.length]; // shortest path tree

        // Initialize values for both parallel arrays
        Arrays.fill(shortestDistances, Integer.MAX_VALUE);
        Arrays.fill(spt, false);

        // Distance from source to source is always 0
        shortestDistances[source] = 0;
        parents[source] = -1;

        for (int count = 1; count < N; count++) {
            // Find the nearest vertex: Call the method which returns the nearest vertex and the minimum distance
            int nearestDistance = Integer.MAX_VALUE, nearestVertex = -1;

            for (int v = 0; v < shortestDistances.length; v++) {
                if (!spt[v] && shortestDistances[v] < nearestDistance) {
                    nearestDistance = shortestDistances[v];
                    nearestVertex = v;
                }
            }

            // Mark the nearest vertex as included in the shortest path tree
            spt[nearestVertex] = true;

            // Processing neighbors of the nearest vertex
            for (int neighborVertex = 0; neighborVertex < N; neighborVertex++) {
                int neighborDistance = graph[nearestVertex][neighborVertex].weight; // distance to neighbor

                if (neighborDistance > 0) { // Do not update if contains no path between the nearest vertex and the neighbor
                    if (nearestDistance + neighborDistance < shortestDistances[neighborVertex]) {
                        parents[neighborVertex] = nearestVertex;
                        shortestDistances[neighborVertex] = nearestDistance + neighborDistance;
                    }
                }
            }
        }

        printSolution(source, shortestDistances, parents);
        return minPath;
    }

    public static Pathway dijkstraImproved(Edge graph[][], int source) {
        Pathway minPath = new Pathway(Integer.MAX_VALUE);

        // Preparation: Create 3 parallel arrays
        int N = graph[0].length;
        DijkstraNode [] nodes = new DijkstraNode[N];

        // Initialize values for both parallel arrays
        Arrays.fill(nodes, new DijkstraNode());

        // Distance from source to source is always 0
        nodes[source].shortestDistance = 0;
        nodes[source].parent = -1;

        for (int count = 1; count < N; count++) {
            // Find the nearest vertex: Call the method which returns the nearest vertex and the minimum distance
            int nearestDistance = Integer.MAX_VALUE, nearestVertex = -1;

            for (int v = 0; v < nodes.length; v++) {
                if (!nodes[v].isOnSPT && nodes[v].shortestDistance < nearestDistance) {
                    nearestDistance = nodes[v].shortestDistance;
                    nearestVertex = v;
                }
            }

            // Mark the nearest vertex as included in the shortest path tree
            nodes[nearestVertex].isOnSPT = true;

            // Processing neighbors of the nearest vertex
            for (int neighborVertex = 0; neighborVertex < N; neighborVertex++) {
                int neighborDistance = graph[nearestVertex][neighborVertex].weight; // distance from nearest vertex to its neighbor
                int newDistance = nearestDistance + neighborDistance;

                if (neighborDistance > 0) { // Do not update if contains no path between the nearest vertex and the neighbor
                    if (newDistance < nodes[neighborVertex].shortestDistance) {
                        nodes[neighborVertex].parent = nearestVertex;
                        nodes[neighborVertex].shortestDistance = nearestDistance + neighborDistance;
                    }
                }
            }
        }

//        printSolution(source, shortestDistances, parents);
        return minPath;
    }

    public static void BFS(Edge graph[][], int source) {
        int N = graph.length;

        boolean [] visited = new boolean[N];
        Queue<Integer> queue = new LinkedList<>();

        queue.add(source);
        visited[source] = true;

        while (!queue.isEmpty()) {
            int current = queue.poll();

            System.out.println(current + " ");

            for (int vertex = 0; vertex < N; vertex++) {
                if (graph[current][vertex].weight != 0 && !visited[vertex]) {
                    queue.add(vertex);

                    visited[vertex] = true;
                }
            }
        }
    }

    public static void DFS(Edge graph[][], int source) {
        int N = graph.length;

        boolean [] visited = new boolean[N];
        Stack<Integer> queue = new Stack<>();

        queue.add(source);
        visited[source] = true;

        while (!queue.isEmpty()) {
            int current = queue.pop();

            System.out.println(current + " ");

            for (int vertex = 0; vertex < N; vertex++) {
                if (graph[current][vertex].weight != 0 && !visited[vertex]) {
                    queue.add(vertex);

                    visited[vertex] = true;
                }
            }
        }
    }

    public static void DFS_Recursive(Edge graph[][], int source, int current, boolean [] visited) {

    }

    private static void printSolution(int source,
                                      int[] distances,
                                      int[] parents) {
        int nVertices = distances.length;
        System.out.print("Vertex\t Distance\tPath");

        for (int vertexIndex = 0; vertexIndex < nVertices; vertexIndex++) {
            if (vertexIndex != source) {
                System.out.print("\n" + source + " -> ");
                System.out.print(vertexIndex + " \t\t ");
                System.out.print(distances[vertexIndex] + "\t\t");
                printPath(vertexIndex, parents);
            }
        }
    }



    private static void printPath(int currentVertex,
                                  int[] parents) {

        // Base case : Source node has been processed
        if (currentVertex == -1) {
            return;
        }
        printPath(parents[currentVertex], parents);
        System.out.print(currentVertex + " ");
    }

}
