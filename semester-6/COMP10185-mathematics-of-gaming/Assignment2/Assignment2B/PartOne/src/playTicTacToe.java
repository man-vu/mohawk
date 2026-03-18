// version 201935.000

import java.util.HashMap;

public class playTicTacToe {

    static boolean DEBUG = true; // not final to allow local debug toggles, ie use debug in 1 method only

    public static HashMap<String, TicTacToeNode> nodes = new HashMap<>();

    public static int[] buildBoards(TicTacToeNode root, char symbol, int level) {
        // A straight forward way to generate at most 9 children per level.
        // If the spot is already filled we skip that child, generating the
        // expected tree.  Note we create the child after the if check to
        // avoid throwing our count of nodes created off.


        for (int i = 0; i < 3; i++) {
            for (int j = 0; j < 3; j++) {
                char[][] newBoard = root.copyBoard();
                if (newBoard[i][j] == Character.MIN_VALUE) {
                    newBoard[i][j] = symbol;
                    String boardStr = TicTacToeNode.getBoardString(newBoard);
                    boolean contains = nodes.containsKey(boardStr);

                    if (!contains) {
                        TicTacToeNode child = new TicTacToeNode();
                        child.board = newBoard;
                        root.children.add(child);
                        nodes.put(boardStr, child);
                    }
                }
            }
        }

        for (TicTacToeNode child : root.children) {
            if (child.isGameWon()) {
                // stop creating branches, we are at a leaf node
                // do not return from here so that the other siblings
                // will be correctly generated
                if (child.isGameWon('X')) {
                    root.xWins++;
                    child.xWins++;
                }
                if (child.isGameWon('O')) {
                    root.oWins++;
                    child.oWins++;
                }
            } else if (!child.isFull()) {
                // if the board is full there's nothing to do, simply iterate
                // to the next sibling.  If the board is not a win, nor a tie
                // then there are more children to create, thus the recursive
                // step appears here
                int[] scores;
                scores = buildBoards(child, symbol == 'O' ? 'X' : 'O', level + 1);
                root.xWins += scores[0];
                root.oWins += scores[1];
            }
        }

        // Once all children are processed we can return the results of the parent
        // node.  To reach this return statement we will have already have created
        // all sub-branches and counted their scores.
        int[] scores = {root.xWins, root.oWins};
        return scores;
    }

    public static void main(String[] args) {
        TicTacToeNode tttTree = new TicTacToeNode();
        nodes.put(tttTree.toString(), tttTree);
        //total number nodes < 1 + 9 + 9*8 + 9*8*7 + ... + 9*8*7*6*5*4*3*2*1 = 986 410
        // 9! = 362,880
        // 3^9 = 19,683
        // Choose Formula with "one too many moves" error = 6,046
        // Minimal without rotation = 5,478
        // Minimal with rotation/reflections = 765

        buildBoards(tttTree, 'X', 0);
        System.out.println(TicTacToeNode.nodes + " nodes created.");
        System.out.printf("X: %d\t\tO: %d\n", tttTree.xWins, tttTree.oWins);

        // Demonstrate symmetry by presenting opening moves
        for (TicTacToeNode child : tttTree.children) {
            System.out.println(child);
            System.out.printf("X: %d\t\tO: %d\n", child.xWins, child.oWins);
        }

        System.out.println("");
    }
}
