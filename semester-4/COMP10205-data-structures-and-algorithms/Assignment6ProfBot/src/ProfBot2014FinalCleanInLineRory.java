import java.awt.Point;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.Stack;

public final class ProfBot2014FinalCleanInLineRory {
    private final int GAMESIZE;
    private final Cell[][] map;
    private final ArrayList<Point> currentHits;
    private final Stack<Point> sinkStack;
    private final BattleShip battleShip;
    private final ArrayList<Integer> shipsStillFloating;
    private int maximumHits;
    private ProfBot2014FinalCleanInLineRory.ShipDirection sinkDirection;

    public ProfBot2014FinalCleanInLineRory(BattleShip b) {
        this.battleShip = b;
        this.GAMESIZE = this.battleShip.boardSize;
        this.map = new Cell[this.GAMESIZE][this.GAMESIZE];
        this.sinkStack = new Stack();
        this.currentHits = new ArrayList();

        for(int x = 0; x < this.GAMESIZE; ++x) {
            for(int y = 0; y < this.GAMESIZE; ++y) {
                this.map[x][y] = new Cell();
            }
        }

        this.shipsStillFloating = new ArrayList();
        this.setShipsFloating();
        this.sinkDirection = ProfBot2014FinalCleanInLineRory.ShipDirection.Unknown;
        this.updatePlacementCount();
    }

    private void setShipsFloating() {
        int[] var1 = this.battleShip.shipSizes();
        int var2 = var1.length;

        for(int var3 = 0; var3 < var2; ++var3) {
            int size = var1[var3];
            this.shipsStillFloating.add(size);
            this.maximumHits += size;
        }

    }

    private void setLastShipFloating() {
        int hits = this.countCells(CellState.Hit) + this.countCells(CellState.Sunk);
        this.shipsStillFloating.clear();
        hits = Math.min(15, hits);
        this.shipsStillFloating.add(this.maximumHits - hits);
    }

    private int countCells(CellState state) {
        int count = 0;

        for(int x = 0; x < this.GAMESIZE; ++x) {
            for(int y = 0; y < this.GAMESIZE; ++y) {
                if (this.map[x][y].getCellState() == state) {
                    ++count;
                }
            }
        }

        return count;
    }

    public void printMap() {
        System.out.println("========================================================");
        System.out.print("Map @ Shot #" + this.battleShip.totalShotsTaken());
        System.out.print(" Sunk = " + this.countCells(CellState.Sunk));
        System.out.println(" Hit = " + this.countCells(CellState.Hit));

        for(int x = 0; x < this.GAMESIZE; ++x) {
            for(int y = 0; y < this.GAMESIZE; ++y) {
                System.out.print(this.map[x][y]);
            }

            System.out.println();
        }

    }

    public final boolean inBounds(Point p) {
        return p.x >= 0 && p.x < this.GAMESIZE && p.y >= 0 && p.y < this.GAMESIZE;
    }

    public final ArrayList<Point> touchingPoints(int x, int y) {
        ArrayList<Point> surround = new ArrayList();
        Point[] PointCandidate = new Point[]{new Point(x + 1, y), new Point(x, y + 1), new Point(x - 1, y), new Point(x, y - 1)};
        Point[] var5 = PointCandidate;
        int var6 = PointCandidate.length;

        for(int var7 = 0; var7 < var6; ++var7) {
            Point check = var5[var7];
            if (this.inBounds(check) && this.map[check.x][check.y].getCellState() == CellState.Empty) {
                surround.add(check);
            }
        }

        return surround;
    }

    protected Point nextInSequence() {
        Point nextShot = null;
        int highestCount = -1;
        int hits = this.countCells(CellState.Hit) + this.countCells(CellState.Sunk);
        int x;
        int y;
        if (hits < this.maximumHits - 1) {
            for(x = 0; x < this.GAMESIZE; ++x) {
                for(y = 0; y < this.GAMESIZE; ++y) {
                    if (this.map[x][y].getCellState() == CellState.Empty && this.map[x][y].getPlaceCount() > highestCount) {
                        nextShot = new Point(x, y);
                        highestCount = this.map[x][y].getPlaceCount();
                    }
                }
            }
        }

        if (hits == this.maximumHits - 1 || highestCount == 0) {
            ArrayList tp;
            for(x = 0; x < this.GAMESIZE; ++x) {
                for(y = 0; y < this.GAMESIZE; ++y) {
                    if (this.map[x][y].getCellState() == CellState.Hit) {
                        tp = this.touchingPoints(x, y);
                        if (tp.size() > 0) {
                            return (Point)tp.get(0);
                        }
                    }
                }
            }

            for(x = 0; x < this.GAMESIZE; ++x) {
                for(y = 0; y < this.GAMESIZE; ++y) {
                    if (this.map[x][y].getCellState() == CellState.Sunk) {
                        tp = this.touchingPoints(x, y);
                        if (tp.size() > 0) {
                            return (Point)tp.get(0);
                        }
                    }
                }
            }
        }

        return nextShot;
    }

    protected Point nextHitAttempt() {
        while(true) {
            if (this.sinkStack.size() > 0) {
                Point best = (Point)this.sinkStack.pop();
                if (this.map[best.x][best.y].getCellState() != CellState.Empty) {
                    continue;
                }

                if (this.currentHits.isEmpty()) {
                    return best;
                }

                if (best.x == ((Point)this.currentHits.get(0)).x && this.sinkDirection != ProfBot2014FinalCleanInLineRory.ShipDirection.Vertical) {
                    return best;
                }

                if (best.y != ((Point)this.currentHits.get(0)).y || this.sinkDirection == ProfBot2014FinalCleanInLineRory.ShipDirection.Horizontal) {
                    continue;
                }

                return best;
            }

            for(int x = 0; x < this.GAMESIZE; ++x) {
                for(int y = 0; y < this.GAMESIZE; ++y) {
                    if (this.map[x][y].getCellState() == CellState.Hit) {
                        this.initializeSinkStack(new Point(x, y));
                        if (this.sinkStack.size() > 0) {
                            return (Point)this.sinkStack.pop();
                        }
                    }
                }
            }

            return null;
        }
    }

    public void MakeShot() {
        int numberSunkBeforeShot = this.battleShip.numberOfShipsSunk();
        Point shot = this.nextHitAttempt();
        if (shot == null) {
            shot = this.nextInSequence();
        }

        if (this.map[shot.x][shot.y].getCellState() != CellState.Empty) {
            System.out.print("DUP @ " + shot + " " + this.map[shot.x][shot.y]);
        }

        if (this.battleShip.shoot(shot)) {
            this.shotHit(shot);
        } else {
            this.shotMiss(shot);
        }

        this.map[shot.x][shot.y].setShotNumber(this.battleShip.totalShotsTaken());
        int numberSunkAfterShot = this.battleShip.numberOfShipsSunk();
        if (numberSunkAfterShot > numberSunkBeforeShot) {
            int shipSunkLength = this.detectSunkLength();
            boolean foundShip = false;

            for(int i = 0; i < this.shipsStillFloating.size() && !foundShip; ++i) {
                if (shipSunkLength == (Integer)this.shipsStillFloating.get(i) && shipSunkLength > 1) {
                    this.shipsStillFloating.remove(i);
                    foundShip = true;
                }
            }

            if (foundShip) {
                this.markAsSunk(shipSunkLength);
            }

            this.map[shot.x][shot.y].setCellState(CellState.Sunk);
            this.sinkStack.clear();
            this.currentHits.clear();
            if (numberSunkAfterShot == this.battleShip.shipSizes().length - 1) {
                this.setLastShipFloating();
            }
        }

    }

    private int detectSunkLength() {
        Point last = (Point)this.currentHits.get(this.currentHits.size() - 1);
        Point secondLast = (Point)this.currentHits.get(Math.max(this.currentHits.size() - 2, 0));
        int count = 0;
        int startY;
        Iterator var5;
        Point p;
        int y;
        if (last.x == secondLast.x) {
            startY = last.y;
            var5 = this.currentHits.iterator();

            while(var5.hasNext()) {
                p = (Point)var5.next();
                if (p.x == last.x && p.y < startY) {
                    startY = p.y;
                }
            }

            for(y = startY; y < this.GAMESIZE && this.map[last.x][y].getCellState() == CellState.Hit; ++y) {
                ++count;
            }
        } else {
            startY = last.x;
            var5 = this.currentHits.iterator();

            while(var5.hasNext()) {
                p = (Point)var5.next();
                if (p.y == last.y && p.x < startY) {
                    startY = p.x;
                }
            }

            for(y = startY; y < this.GAMESIZE && this.map[y][last.y].getCellState() == CellState.Hit; ++y) {
                ++count;
            }
        }

        return count;
    }

    public void markAsSunk(int shipLength) {
        Point last = (Point)this.currentHits.get(this.currentHits.size() - 1);
        Point secondLast = (Point)this.currentHits.get(Math.max(this.currentHits.size() - 2, 0));
        int startY;
        Iterator var5;
        Point p;
        int endy;
        int y;
        if (last.x == secondLast.x) {
            startY = last.y;
            var5 = this.currentHits.iterator();

            while(var5.hasNext()) {
                p = (Point)var5.next();
                if (p.x == last.x && p.y < startY) {
                    startY = p.y;
                }
            }

            endy = startY + shipLength;

            for(y = startY; y < endy; ++y) {
                this.map[last.x][y].setCellState(CellState.Sunk);
            }
        } else {
            startY = last.x;
            var5 = this.currentHits.iterator();

            while(var5.hasNext()) {
                p = (Point)var5.next();
                if (p.y == last.y && p.x < startY) {
                    startY = p.x;
                }
            }

            endy = startY + shipLength;

            for(y = startY; y < endy; ++y) {
                this.map[y][last.y].setCellState(CellState.Sunk);
            }
        }

    }

    private void initializeSinkStack(Point p) {
        this.sinkStack.clear();
        ArrayList<Point> potentialShots = this.touchingPoints(p.x, p.y);
        Collections.sort(potentialShots, new Comparator<Point>() {
            public int compare(Point p2, Point p1) {
                return ProfBot2014FinalCleanInLineRory.this.map[p1.x][p1.y].getPlaceCount() - ProfBot2014FinalCleanInLineRory.this.map[p2.x][p2.y].getPlaceCount();
            }
        });

        for(int i = potentialShots.size() - 1; i >= 0; --i) {
            this.sinkStack.push((Point)potentialShots.get(i));
        }

    }

    public void shotHit(Point shot) {
        this.map[shot.x][shot.y].setCellState(CellState.Hit);
        if (this.currentHits.isEmpty()) {
            this.sinkDirection = ProfBot2014FinalCleanInLineRory.ShipDirection.Unknown;
        }

        if (this.sinkStack.empty()) {
            this.currentHits.add(shot);
            this.initializeSinkStack(shot);
        } else {
            ArrayList<Point> shotOptions = this.touchingPoints(shot.x, shot.y);
            this.currentHits.add(shot);
            Iterator var3;
            Point p;
            if (shot.x == ((Point)this.currentHits.get(0)).x) {
                this.sinkDirection = ProfBot2014FinalCleanInLineRory.ShipDirection.Horizontal;
                var3 = shotOptions.iterator();

                while(var3.hasNext()) {
                    p = (Point)var3.next();
                    if (p.x == shot.x) {
                        this.sinkStack.push(p);
                    }
                }
            } else if (shot.y == ((Point)this.currentHits.get(0)).y) {
                this.sinkDirection = ProfBot2014FinalCleanInLineRory.ShipDirection.Vertical;
                var3 = shotOptions.iterator();

                while(var3.hasNext()) {
                    p = (Point)var3.next();
                    if (p.y == shot.y) {
                        this.sinkStack.push(p);
                    }
                }
            }
        }

    }

    public void shotMiss(Point shot) {
        this.map[shot.x][shot.y].setCellState(CellState.Miss);
    }

    private boolean canPlaceShip(Cell cell) {
        return cell.getCellState() == CellState.Empty || cell.getCellState() == CellState.Hit;
    }

    private void updatePlacementCount() {
        int length;
        for(int x = 0; x < this.GAMESIZE; ++x) {
            for(length = 0; length < this.GAMESIZE; ++length) {
                this.map[x][length].resetCount();
            }
        }

        Iterator var7 = this.shipsStillFloating.iterator();

        int y;
        int x;
        boolean canPlace;
        int l;
        while(var7.hasNext()) {
            length = (Integer)var7.next();

            for(y = 0; y < this.GAMESIZE; ++y) {
                for(x = 0; x < this.GAMESIZE - length + 1; ++x) {
                    canPlace = true;

                    for(l = 0; l < length; ++l) {
                        if (!this.canPlaceShip(this.map[y][x + l])) {
                            canPlace = false;
                            break;
                        }
                    }

                    if (canPlace) {
                        for(l = 0; l < length; ++l) {
                            this.map[y][x + l].incrementPlaceCount();
                        }
                    }
                }
            }
        }

        var7 = this.shipsStillFloating.iterator();

        while(var7.hasNext()) {
            length = (Integer)var7.next();

            for(y = 0; y < this.GAMESIZE; ++y) {
                for(x = 0; x < this.GAMESIZE - length + 1; ++x) {
                    canPlace = true;

                    for(l = 0; l < length; ++l) {
                        if (!this.canPlaceShip(this.map[x + l][y])) {
                            canPlace = false;
                            break;
                        }
                    }

                    if (canPlace) {
                        for(l = 0; l < length; ++l) {
                            this.map[x + l][y].incrementPlaceCount();
                        }
                    }
                }
            }
        }

    }

    private void updatePlacementCount(Point shot) {
        int x = shot.x;
        int y = shot.y;
        Iterator var4 = this.shipsStillFloating.iterator();

        while(var4.hasNext()) {
            int length = (Integer)var4.next();
            int l = 1;

            for(int dec = length - 1; l < length; --dec) {
                if (this.inBounds(new Point(shot.x, shot.y + l))) {
                    this.map[x][y + l].decrementPlaceCount(dec);
                }

                if (this.inBounds(new Point(shot.x, shot.y - l))) {
                    this.map[x][y - l].decrementPlaceCount(dec);
                }

                if (this.inBounds(new Point(shot.x, shot.y - 1))) {
                    this.map[x + l][y].decrementPlaceCount(dec);
                }

                if (this.inBounds(new Point(shot.x, shot.y + l))) {
                    this.map[x - l][y].decrementPlaceCount(dec);
                }

                ++l;
            }
        }

    }

    private static enum ShipDirection {
        Unknown,
        Vertical,
        Horizontal;

        private ShipDirection() {
        }
    }
}
