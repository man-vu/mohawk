import battleship.BattleShip;
import java.awt.Point;

/**
 * This battleship bot uses Probability Density Function and Parity Shooting (only when the last ship is the smallest ship
 *
 * The best score this bot has ever achieved is 45.75, though there are a lot of fluctuations
 *
 * @author Man Vu and Huy Mac
 */

public class DrInvisible_Bot {
    private final BattleShip battleShip;
    private final VirtualField virtualField;

    /**
     * Constructor keeps a copy of the BattleShip instance
     *
     * @param b previously created battleship instance - should be a new game
     */
    public DrInvisible_Bot(BattleShip b) {
        this.battleShip = b;
        virtualField = new VirtualField(battleShip.shipSizes());
    }

    /**
     * Create a random shot and calls the battleship shoot method
     *
     * @return true if a Ship is hit, false otherwise
     */

    public boolean fireShot() {
        int shipsSunkBeforeShot = this.battleShip.numberOfShipsSunk();
        adjustStrategyIfOnlyOneSmallShipLeft();
        virtualField.updateProbability();

        Point shot = getShot();
        boolean hit = this.battleShip.shoot(shot);

        updateAfterShot(shot, hit, shipsSunkBeforeShot);
        return hit;
    }

    private void adjustStrategyIfOnlyOneSmallShipLeft() {
        if (virtualField.isOnlyOneSmallShipLeft()) {
            virtualField.diagonalSkew();
        }
    }

    private Point getShot() {
        Point shot = virtualField.sinkMode();
        return shot != null ? shot : virtualField.getNextShot();
    }

    private void updateAfterShot(Point shot, boolean hit, int shipsSunkBeforeShot) {
        if (hit) {
            virtualField.handleShotHit(shot);
        } else {
            virtualField.board[shot.x][shot.y].setCellState(CellState.Miss);
        }

        if (virtualField.shipWasSunkWithLastShot(shipsSunkBeforeShot, battleShip)) {
            updateAfterShipSunk(shot);
        }
    }

    private void updateAfterShipSunk(Point shot) {
        int sunkShipLength = virtualField.getSunkLength();
        virtualField.removeShipOfLengthFromAliveShips(sunkShipLength);
        virtualField.setCellStateSunkForShipOfLength(sunkShipLength);
        virtualField.board[shot.x][shot.y].setCellState(CellState.Sunk);
        virtualField.resetAfterShipSunk();

        if (virtualField.isOnlyOneSmallShipLeft()) {
            virtualField.setAliveShipsToRemainingShip();
        }
    }
}
