

public final class Cell {
    CellState state;
    int placeCount;
    int shotNumber;

    public Cell() {
        this.state = CellState.Empty;
        this.placeCount = 0;
        this.shotNumber = 0;
    }

    public final int getPlaceCount() {
        return this.placeCount;
    }

    public final void decrementPlaceCount(int dec) {
        this.placeCount -= dec;
    }

    public final void incrementPlaceCount() {
        ++this.placeCount;
    }

    public final void resetCount() {
        this.placeCount = 0;
    }

    public final CellState getCellState() {
        return this.state;
    }

    public final void setCellState(CellState newState) {
        this.state = newState;
    }

    public final void setShotNumber(int number) {
        this.shotNumber = number;
    }

    public final String toString() {
        return this.state != CellState.Empty ? String.format("[%s,%2d,%2d]", this.state, this.placeCount, this.shotNumber) : String.format("[  %2d   ]", this.placeCount);
    }
}
