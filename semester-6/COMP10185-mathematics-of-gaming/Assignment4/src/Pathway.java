import java.util.ArrayList;

public class Pathway {
    ArrayList<Edge> edgeList;
    int weight;
    int mobs;

    public Pathway(int weight) {
        edgeList = new ArrayList<>();
        this.weight = weight;
        this.mobs = 0;
    }

    public void addPath(Edge edge) {
        edgeList.add(edge);
        weight += edge.weight;
    }

    public void printPath() {
        System.out.println("Total weight = " + weight);
        for (Edge edge: edgeList) {
            System.out.println(edge);
        }
    }
}
