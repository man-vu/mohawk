public class DijkstraNode {
    int parent;
    int shortestDistance;
    boolean isOnSPT;

    public DijkstraNode() {
        this.parent = 0;
        this.shortestDistance = Integer.MAX_VALUE;
        this.isOnSPT = false;
    }
}
