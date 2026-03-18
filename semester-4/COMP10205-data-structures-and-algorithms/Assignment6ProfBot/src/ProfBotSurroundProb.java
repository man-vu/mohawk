import java.awt.Point;
import java.util.*;

public class ProfBotSurroundProb {
    protected int gameSize;
    protected CellState[][] map;
    protected int[][] probCount;
    protected Point firstHit;
    protected Stack<Point> hitStack;
    protected BattleShip battleShip;

    public ProfBotSurroundProb(BattleShip b) {
        this.battleShip = b;
        this.gameSize = b.boardSize;
        this.map = new CellState[this.gameSize][this.gameSize];
        this.probCount = new int[this.gameSize][this.gameSize];
        this.hitStack = new Stack();
        this.firstHit = null;
        this.clearMap();
    }

    private void clearMap() {
        for(int x = 0; x < this.gameSize; ++x) {
            for(int y = 0; y < this.gameSize; ++y) {
                this.map[x][y] = CellState.Empty;
            }
        }

    }

    private void printMap() {
        System.out.println("Map");

        for(int x = 0; x < this.gameSize; ++x) {
            for(int y = 0; y < this.gameSize; ++y) {
                System.out.print(this.map[x][y]);
            }

            System.out.println();
        }

    }

    public boolean inBounds(Point p) {
        return p.x >= 0 && p.x < this.gameSize && p.y >= 0 && p.y < this.gameSize;
    }

    public ArrayList<Point> touchingPoints(Point p) {
        ArrayList<Point> surround = new ArrayList();
        Point[] PointCandidate = new Point[]{new Point(p.x + 1, p.y), new Point(p.x, p.y + 1), new Point(p.x - 1, p.y), new Point(p.x, p.y - 1)};
        Point[] var4 = PointCandidate;
        int var5 = PointCandidate.length;

        for(int var6 = 0; var6 < var5; ++var6) {
            Point check = var4[var6];
            if (this.inBounds(check) && this.map[check.x][check.y] == CellState.Empty) {
                surround.add(check);
            }
        }

        return surround;
    }

    protected Point nextInSequence() {
        Point nextShot = new Point(0, 0);
        int highestCount = -1;

        for(int x = 0; x < this.gameSize; ++x) {
            for(int y = 0; y < this.gameSize; ++y) {
                if (this.map[x][y] == CellState.Empty && this.probCount[x][y] > highestCount) {
                    nextShot = new Point(x, y);
                    highestCount = this.probCount[x][y];
                }
            }
        }

        return nextShot;
    }

    protected Point nextHitAttempt() {
        Point next = null;

        while(this.hitStack.size() > 0) {
            next = (Point)this.hitStack.pop();
            if (this.map[next.x][next.y] == CellState.Empty) {
                break;
            }
        }

        return next;
    }

    public void MakeShot() {
        this.updateProbabilityMap();
        int numberSunk = this.battleShip.numberOfShipsSunk();
        Point shot = this.nextHitAttempt();
        if (shot == null) {
            shot = this.nextInSequence();
        }

        if (this.map[shot.x][shot.y] != CellState.Empty) {
            System.out.print("DUP ");
        }

        if (this.battleShip.shoot(shot)) {
            this.shotHit(shot);
        } else {
            this.shotMiss(shot);
        }

        if (this.battleShip.numberOfShipsSunk() > numberSunk) {
            this.hitStack.clear();
        }

    }

    public void shotHit(Point shot) {
        this.map[shot.x][shot.y] = CellState.Hit;
        if (this.hitStack.empty()) {
            this.firstHit = shot;
            ArrayList<Point> potentialShots = this.touchingPoints(shot);
            Collections.sort(potentialShots, Comparator.comparingInt(p -> this.probCount[p.x][p.y]));
            Iterator var3 = potentialShots.iterator();

            while(var3.hasNext()) {
                Point p = (Point)var3.next();
                this.hitStack.push(p);
            }
        } else {
            Iterator var5;
            Point p;
            if (shot.x == this.firstHit.x) {
                var5 = this.touchingPoints(shot).iterator();

                while(var5.hasNext()) {
                    p = (Point)var5.next();
                    if (p.x == shot.x) {
                        this.hitStack.push(p);
                    }
                }
            } else if (shot.y == this.firstHit.y) {
                var5 = this.touchingPoints(shot).iterator();

                while(var5.hasNext()) {
                    p = (Point)var5.next();
                    if (p.y == shot.y) {
                        this.hitStack.push(p);
                    }
                }
            }
        }

    }

    public void shotMiss(Point shot) {
        this.map[shot.x][shot.y] = CellState.Miss;
    }

    private void updateProbabilityMap() {
        int y;
        for(int x = 0; x < this.gameSize; ++x) {
            for(y = 0; y < this.gameSize; ++y) {
                this.probCount[x][y] = 0;
            }
        }

        int[] var9 = this.battleShip.shipSizes();
        y = var9.length;

        int var10002;
        int var3;
        int length;
        int x;
        boolean canPlace;
        int l;
        for(var3 = 0; var3 < 5; ++var3) {
            length = var9[var3];

            for(y = 0; y < this.gameSize; ++y) {
                for(x = 0; x < this.gameSize - length + 1; ++x) {
                    canPlace = true;

                    for(l = 0; l < length; ++l) {
                        if (this.map[y][x + l] == CellState.Miss) {
                            canPlace = false;
                            break;
                        }
                    }

                    if (canPlace) {
                        for(l = 0; l < length; ++l) {
                            var10002 = this.probCount[y][x + l]++;
                        }
                    }
                }
            }
        }

        var9 = this.battleShip.shipSizes();
        y = var9.length;

        for(var3 = 0; var3 < 5; ++var3) {
            length = var9[var3];

            for(y = 0; y < this.gameSize; ++y) {
                for(x = 0; x < this.gameSize - length + 1; ++x) {
                    canPlace = true;

                    for(l = 0; l < length; ++l) {
                        if (this.map[x + l][y] == CellState.Miss) {
                            canPlace = false;
                            break;
                        }
                    }

                    if (canPlace) {
                        for(l = 0; l < length; ++l) {
                            var10002 = this.probCount[x + l][y]++;
                        }
                    }
                }
            }
        }

    }
}
