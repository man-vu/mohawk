public enum CellState {
    Empty,
    Hit,
    Miss,
    Sunk;

    private CellState() {
    }

    public String toString() {
        switch(this) {
            case Empty:
                return ".";
            case Hit:
                return "x";
            case Miss:
                return "o";
            case Sunk:
                return "*";
            default:
                return "?";
        }
    }
}