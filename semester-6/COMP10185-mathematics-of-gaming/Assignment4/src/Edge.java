public class Edge {
    public Vertex start;
    public Vertex dest;
    public int weight;

    public Edge(Vertex start, Vertex dest, int weight) {
        this.setStart(start);
        this.setDest(dest);
        this.weight = weight;
    }

    public void setStart(Vertex start) {
        this.start = start;
    }

    public Vertex getDest() {
        return dest;
    }

    public void setDest(Vertex dest) {
        this.dest = dest;
    }

    @Override
    public String toString() {
        return String.format("%s[%d] - %s[%d] = %d", start.name, start.id, dest.name, dest.id, weight);
    }
}
