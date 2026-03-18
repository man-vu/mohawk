public class Main {
    static final int N = 100000;
    static final int NUMBER_OF_DOORS = 1000;

    public static void main(String[] args) {
        int winsIfSwitched = simulateGames(true);
        int winsIfUnswitched = simulateGames(false);

        System.out.println("Wins if switched door = " + winsIfSwitched);
        System.out.println("Wins if remained door = " + winsIfUnswitched);
    }

    private static int simulateGames(boolean toSwitch) {
        int wins = 0;
        for (int i = 0; i < N; i++) {
            Game game = new Game(NUMBER_OF_DOORS);

            boolean result = game.simulate(toSwitch);

            if (result) {
                wins++;
            }
        }

        return wins;
    }
}
