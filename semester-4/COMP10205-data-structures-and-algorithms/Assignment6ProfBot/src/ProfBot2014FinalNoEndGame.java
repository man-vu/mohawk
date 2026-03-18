import java.awt.Point;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.Stack;

public class ProfBot2014FinalNoEndGame {
    public final boolean MARKSUNK = true;
    public final int MINSHIPKEEP = 1;
    public final int ABORTSHIPDETECT = 100;
    protected boolean shipSizeDetect = true;
    protected final int GAMESIZE;
    protected Cell[][] map;
    protected ArrayList<Point> currentHits;
    protected Stack<Point> sinkStack;
    protected BattleShip battleShip;
    protected ArrayList<Integer> shipsStillFloating;

    public ProfBot2014FinalNoEndGame(BattleShip b) {
        this.battleShip = b;
        this.GAMESIZE = this.battleShip.boardSize;
        this.map = new Cell[this.GAMESIZE][this.GAMESIZE];
        this.sinkStack = new Stack();

        for(int x = 0; x < this.GAMESIZE; ++x) {
            for(int y = 0; y < this.GAMESIZE; ++y) {
                this.map[x][y] = new Cell();
            }
        }

        this.resetShipsFloating();
        this.updatePlacementCount();
    }

    private void resetShipsFloating() {
        this.shipsStillFloating = new ArrayList();
        int[] var1 = this.battleShip.shipSizes();
        int var2 = var1.length;

        for(int var3 = 0; var3 < var2; ++var3) {
            int length = var1[var3];
            this.shipsStillFloating.add(length);
        }

    }

    public void printMap() {
        System.out.println("Map");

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

        int x;
        int y;
        for(x = 0; x < this.GAMESIZE; ++x) {
            for(y = 0; y < this.GAMESIZE; ++y) {
                if (this.map[x][y].getCellState() == CellState.Empty && this.map[x][y].getPlaceCount() > highestCount) {
                    nextShot = new Point(x, y);
                    highestCount = this.map[x][y].getPlaceCount();
                }
            }
        }

        if (highestCount == 0) {
            for(x = 0; x < this.GAMESIZE; ++x) {
                for(y = 0; y < this.GAMESIZE; ++y) {
                    if (this.map[x][y].getCellState() == CellState.Hit || this.map[x][y].getCellState() == CellState.Sunk) {
                        ArrayList<Point> tp = this.touchingPoints(x, y);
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

                return best;
            }

            for(int x = 0; x < this.GAMESIZE; ++x) {
                for(int y = 0; y < this.GAMESIZE; ++y) {
                    if (this.map[x][y].getCellState() == CellState.Hit) {
                        ArrayList<Point> potentialShots = this.touchingPoints(x, y);
                        if (potentialShots.size() > 0) {
                            return (Point)potentialShots.get(0);
                        }
                    }
                }
            }

            return null;
        }
    }

    public void MakeShot() {
        this.updatePlacementCount();
        int numberSunk = this.battleShip.numberOfShipsSunk();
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
        if (this.battleShip.totalShotsTaken() >= 100) {
            this.shipSizeDetect = false;
            this.resetShipsFloating();
        }

        if (this.battleShip.numberOfShipsSunk() > numberSunk) {
            if (this.shipSizeDetect) {
                int shipSunkLength = this.detectSunkLength();
                boolean foundShip = false;

                for(int i = 0; i < this.shipsStillFloating.size() && !foundShip; ++i) {
                    if (shipSunkLength == (Integer)this.shipsStillFloating.get(i) && shipSunkLength > 1) {
                        this.shipsStillFloating.remove(i);
                        foundShip = true;
                    }
                }

                if ((foundShip || shipSunkLength <= 1) && foundShip) {
                    this.markAsSunk(shipSunkLength);
                }
            }

            this.map[shot.x][shot.y].setCellState(CellState.Sunk);
            this.sinkStack.clear();
            this.currentHits.clear();
        }

    }

    int detectSunkLength() {
        Point last = (Point)this.currentHits.get(this.currentHits.size() - 1);
        Point first = (Point)this.currentHits.get(0);
        int count = 0;
        int increment;
        int y;
        if (last.x == first.x) {
            increment = last.y - first.y > 0 ? -1 : 1;

            for(y = last.y; y >= 0 && y < this.GAMESIZE && this.map[last.x][y].getCellState() == CellState.Hit; y += increment) {
                ++count;
            }
        } else {
            increment = last.x - first.x > 0 ? -1 : 1;

            for(y = last.x; y >= 0 && y < this.GAMESIZE && this.map[y][last.y].getCellState() == CellState.Hit; y += increment) {
                ++count;
            }
        }

        return count;
    }

    public void markAsSunk(int shipLength) {
        Point last = (Point)this.currentHits.get(this.currentHits.size() - 1);
        Point first = (Point)this.currentHits.get(0);
        int increment;
        int y;
        int i;
        if (last.x == first.x) {
            increment = last.y - first.y > 0 ? -1 : 1;
            y = last.y;

            for(i = 0; i < shipLength; y += increment) {
                this.map[last.x][y].setCellState(CellState.Sunk);
                ++i;
            }
        } else {
            increment = last.x - first.x > 0 ? -1 : 1;
            y = last.x;

            for(i = 0; i < shipLength; y += increment) {
                this.map[y][last.y].setCellState(CellState.Sunk);
                ++i;
            }
        }

    }

    private void initializeSinkStack(Point p) {
        this.sinkStack.clear();
        ArrayList<Point> potentialShots = this.touchingPoints(p.x, p.y);
        Collections.sort(potentialShots, new Comparator<Point>() {
            public int compare(Point p2, Point p1) {
                return ProfBot2014FinalNoEndGame.this.map[p1.x][p1.y].getPlaceCount() - ProfBot2014FinalNoEndGame.this.map[p2.x][p2.y].getPlaceCount();
            }
        });

        for(int i = potentialShots.size() - 1; i >= 0; --i) {
            this.sinkStack.push((Point)potentialShots.get(i));
        }

    }

    public void shotHit(Point shot) {
        this.map[shot.x][shot.y].setCellState(CellState.Hit);
        if (this.sinkStack.empty()) {
            this.currentHits = new ArrayList();
            this.currentHits.add(shot);
            this.initializeSinkStack(shot);
        } else {
            ArrayList<Point> shotOptions = this.touchingPoints(shot.x, shot.y);
            this.currentHits.add(shot);
            Iterator var3;
            Point p;
            if (shot.x == ((Point)this.currentHits.get(0)).x) {
                var3 = shotOptions.iterator();

                while(var3.hasNext()) {
                    p = (Point)var3.next();
                    if (p.x == shot.x) {
                        this.sinkStack.push(p);
                    }
                }
            } else if (shot.y == ((Point)this.currentHits.get(0)).y) {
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

    private final boolean canPlaceShip(Cell cell) {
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
}
