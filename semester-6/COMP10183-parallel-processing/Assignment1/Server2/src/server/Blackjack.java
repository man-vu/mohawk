package server;

/**
 * <h1>BlackJackProtocol!</h1>
 * This class is to manage how the program work
 * <p>
 *
 * @author VanPhuc Pham
 * @version 1.0
 */

import java.util.ArrayList;

public class Blackjack {
    private volatile int endGamePlayer = 0;
    private int numberOfPlayer;
    private Deck remainingCardsDeck;
    private Deck dealerDeck;
    ArrayList<Deck> playerDecks = new ArrayList<>();
    private boolean readyToPlay = false;
    protected volatile int whoseTurn = -1;

    /**
     * BlackJackProtocol constructor
     *
     * @param numberOfPlayer in a table
     */
    public Blackjack(int numberOfPlayer) {
        this.numberOfPlayer = numberOfPlayer;
    }

    public synchronized int getWhoseTurn() {
        return whoseTurn;
    }

    /**
     * This function create an array list of player's decks and one deck for the
     * dealer. Then it deals each players and dealer one card twice
     */
    public void createGame() {
        remainingCardsDeck = new Deck();
        dealerDeck = new Deck();

        this.remainingCardsDeck.createFullDeck();
        this.remainingCardsDeck.shuffle();

        for (int i = 0; i < getNumberOfPlayer(); i++) {
            Deck playerDeck = new Deck();
            playerDecks.add(playerDeck);
        }
    }

    public void startGame() {
        for (int i = 0; i < 2; i++) {
            for (Deck player : playerDecks) {
                player.drawFrom(remainingCardsDeck);
            }
            dealerDeck.drawFrom(remainingCardsDeck);
        }

        System.out.println("Dealer first card: " + dealerDeck.getCard(0));
        System.out.println("Dealer second card: " + dealerDeck.getCard(1));
    }

    /**
     * Display all the table information: + Players' card + Dealer's first card +
     * Show the position of player in the table
     *
     * @return table information string
     */
    public synchronized String endGame() {
        if (getNumberOfPlayer() <= getEndGamePlayer()) {
            String response = "Game over";
            response += "\nThe table: ";
            response += "Dealer Hand: " + dealerDeck.getCard(0) + ", xx" + "\n";
            for (int i = 0; i < getNumberOfPlayer(); i++) {
                response += "Player:" + playerDecks.get(i).toString() + "\n";
            }

            return response;
        }

        return "";
    }

    /**
     * Display the cards in the dealer's deck;
     *
     * @return int This returns sum of numA and numB.
     */
    public String getDealerHand() {
        String dealerInformation = "Dealer Hand";
        dealerInformation += dealerDeck.toString();
        return dealerInformation;
    }

    /**
     * Display all the table information: + Players' card + Dealer's first card +
     * Show the position of player in the table
     *
     * @param id player's id to show where the player is
     * @return table information string
     */
    public String getTable(int id) {
        id--;
        String response = "\nThe table: \n";
        response += "Dealer Hand: " + dealerDeck.getCard(0) + ", xx" + "\n";
        for (int i = 0; i < getNumberOfPlayer(); i++) {
            if (id == i) {
                response += "Player " + i + ": " + playerDecks.get(i).toString() + "   <--- You" + "\n";
            } else {
                response += "Player " + i + ": " + playerDecks.get(i).toString() + "\n";
            }
        }

        return response;
    }

    /**
     * Check if the current turn can play game
     *
     * @param id current player id
     * @return boolean
     */
    public boolean isMyTurn(int id) {
        return id == getWhoseTurn();
    }

    /**
     * Check if all players are in the table and start game
     *
     * @param id current player id
     */
    public synchronized void blackJackTime(int id) {
        System.out.println("Blackjack time");

        notifyAll();
        while (id != getWhoseTurn() && !readyToPlay) {

            try {
                wait();

            } catch (InterruptedException e) {
                e.printStackTrace();
            }

        }

        System.out.println("Playing");
    }

    public String getCurrentInformation(int playerId) {
        String response = "";

//        response += "\nPlayer " + playerId;
        response += "\nYou are holding " + playerDecks.get(playerId).getCardsValue();

        return response;
    }

    /**
     * Contain game logic: + Ask if player want a new card + Check if the player go
     * bust
     *
     * @param playerId current player id
     * @param input    user's input to accept the new card or not
     * @return String
     */

    public synchronized String askCard(int playerId, String input) {
        String theOutput = input.equals("y") ? "" : getCurrentInformation(playerId);

        if (input.equals("y")) {
            playerDecks.get(playerId).drawFrom(remainingCardsDeck);

            if (playerDecks.get(playerId).getCardsValue() <= 21) {
                theOutput = input.equals("y") ? "" : getCurrentInformation(playerId);
                theOutput += "\nTake another card? (y/n)";
            } else {
                theOutput += "\nYou go bust! Please wait for other player!!!!!!";
                endGamePlayer = getEndGamePlayer() + 1;
                whoseTurn += 1;
            }
        } else if (input.equals("n")) {
            if (playerDecks.get(playerId).getCardsValue() < 16) {
                playerDecks.get(playerId).drawFrom(remainingCardsDeck);
                theOutput += "\nYour value is under 16, you have to take one more card";
                theOutput += "\nAfter take a card, You are holding " + playerDecks.get(playerId).getCardsValue();
                theOutput += "\nTake another card? (y/n)";
            } else {
                theOutput += "\nPlease wait for the other player!!!!!!";
                endGamePlayer = getEndGamePlayer() + 1;
                whoseTurn += 1;
            }
        } else {
            theOutput = "\nNow it's your turn, please press y/n to play\n" + theOutput;
            theOutput += "\nTake another card? (y/n)";
        }
        return theOutput;
    }

    /**
     * set readyToPlay to true
     */
    public void setReadyToPlay() {
        this.readyToPlay = true;
    }

    /**
     * get ready to Play
     */
    public boolean getReadyToPlay() {
        return this.readyToPlay;
    }

    public synchronized int getEndGamePlayer() {
        return endGamePlayer;
    }

    public synchronized int getNumberOfPlayer() {
        return numberOfPlayer;
    }
}
