public class Assignment6 {
    static final int NUMBEROFGAMES = 10000;
    static final int BOARDSIZE = 10;
    static final int[] SHIPSIZES = new int[]{2, 3, 3, 4, 5};

    public Assignment6() {
    }

    public static void profBotSurroundProbSolution() {
        int totalShots = 0;
        long start = System.nanoTime();

        for(int game = 0; game < 10000; ++game) {
            BattleShip battleShip = new BattleShip(10, SHIPSIZES);
            ProfBotSurroundProb profBot = new ProfBotSurroundProb(battleShip);
            ProfBot2014FinalCleanInLineRory profBot2014FinalCleanInLineRory = new ProfBot2014FinalCleanInLineRory(battleShip);
            ProfBot2014FinalClean profBot2014FinalClean = new ProfBot2014FinalClean(battleShip);
            ProfBotSurround profBotSurround = new ProfBotSurround(battleShip);
            ProfBot2014FinalNoEndGame profBot2014FinalNoEndGame = new ProfBot2014FinalNoEndGame(battleShip);
            ProfBot2014FinalCleanInLine profBot2014FinalCleanInLine = new ProfBot2014FinalCleanInLine(battleShip);

            while(!battleShip.allSunk()) {
                profBot2014FinalCleanInLine.MakeShot();
            }

            int gameShots = battleShip.totalShotsTaken();
            totalShots += gameShots;
        }

        long timeRequired = (System.nanoTime() - start) / 1000000L;
        System.out.printf("ProfBotSurroundProb     - The Average = %.2f time = %8d ms\n", (double)totalShots / 10000.0D, timeRequired);
    }

    public static void main(String[] args) {
        System.out.println(BattleShip.version());
        profBotSurroundProbSolution();
    }
}
