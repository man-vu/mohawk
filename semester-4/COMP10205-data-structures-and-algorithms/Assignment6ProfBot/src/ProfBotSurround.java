import java.awt.Point;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Queue;
import java.util.Stack;

public class ProfBotSurround {
    protected final int STEPX = 3;
    protected int gameSize;
    protected CellState[][] map;
    protected int[][] probCount;
    protected Stack<Point> hitStack;
    protected Queue<Point> stratArrayList;
    protected HashSet<Point> blocked;
    protected BattleShip battleShip;

    public ProfBotSurround(BattleShip b) {
        this.battleShip = b;
        this.gameSize = b.boardSize;
        this.map = new CellState[this.gameSize][this.gameSize];
        this.probCount = new int[this.gameSize][this.gameSize];
        this.hitStack = new Stack();
        this.stratArrayList = new ArrayDeque();
        this.blocked = new HashSet();

        for(int y = 0; y < this.gameSize; ++y) {
            int startX = (y + 1) % 3;

            for(int x = startX; x < this.gameSize; x += 3) {
                this.stratArrayList.add(new Point(x, y));
            }
        }

        this.clearMap();
    }

    private void clearMap() {
        for(int x = 0; x < this.gameSize; ++x) {
            for(int y = 0; y < this.gameSize; ++y) {
                this.map[x][y] = CellState.Empty;
            }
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
            if (this.inBounds(check) && !this.blocked.contains(check) && this.map[check.x][check.y] == CellState.Empty) {
                surround.add(check);
            }
        }

        return surround;
    }

    public boolean canBlock(Point p) {
        ArrayList<Point> PointCandidates = this.touchingPoints(p);
        Iterator var3 = PointCandidates.iterator();

        Point check;
        do {
            if (!var3.hasNext()) {
                return true;
            }

            check = (Point)var3.next();
        } while(this.map[check.x][check.y] == CellState.Miss);

        return false;
    }

    public void updateMap(Point p) {
        ArrayList<Point> touching = this.touchingPoints(p);
        Iterator var3 = touching.iterator();

        while(var3.hasNext()) {
            Point check = (Point)var3.next();
            if (this.canBlock(check)) {
                this.blocked.add(check);
            }
        }

    }

    protected Point nextInSequence() {
        while(true) {
            Point bestcoordempty;
            if (this.stratArrayList.size() > 0) {
                bestcoordempty = (Point)this.stratArrayList.remove();
                if (this.map[bestcoordempty.x][bestcoordempty.y] != CellState.Empty) {
                    continue;
                }

                return bestcoordempty;
            }

            bestcoordempty = new Point(0, 0);
            boolean foundEmpty = false;

            for(int y = 0; y < this.gameSize && !foundEmpty; ++y) {
                for(int x = 0; x < this.gameSize && !foundEmpty; ++x) {
                    if (this.map[x][y] == CellState.Empty && !this.blocked.contains(new Point(x, y))) {
                        bestcoordempty = new Point(x, y);
                        foundEmpty = true;
                    }
                }
            }

            return bestcoordempty;
        }
    }

    protected Point nextHitAttempt() {
        while(true) {
            if (this.hitStack.size() > 0) {
                Point next = (Point)this.hitStack.pop();
                if (this.map[next.x][next.y] != CellState.Empty) {
                    continue;
                }

                return next;
            }

            return null;
        }
    }

    public void MakeShot() {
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

        this.updateMap(shot);
    }

    public void shotHit(Point shot) {
        this.map[shot.x][shot.y] = CellState.Hit;
        Iterator var2 = this.touchingPoints(shot).iterator();

        while(var2.hasNext()) {
            Point p = (Point)var2.next();
            this.hitStack.push(p);
        }

    }

    public void shotMiss(Point shot) {
        this.map[shot.x][shot.y] = CellState.Miss;
    }
}
