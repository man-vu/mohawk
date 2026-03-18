package server;

import java.io.File;  // Import the File class
import java.io.FileNotFoundException;  // Import this class to handle errors
import java.util.Scanner; // Import the Scanner class to read text files
import java.util.ArrayList;
import java.util.Random;

public class Deck {
    private ArrayList<Card> cards;

    public Deck() {
        this.cards = new ArrayList<>();
    }
    /**
     * The constructor of a Deck
     */
    /**
     * Create a deck with 52 cards
     */
    public void createFullDeck() {
        //Generate Cards
        for (Suit cardSuit : Suit.values()) {
            for (Value cardValue : Value.values()) {
                this.cards.add(new Card(cardSuit, cardValue));
            }
        }
    }

    /**
     * display all the cards from the deck
     */

    public String toString() {
        String cardListOutput = "";

        for (Card aCard : this.cards) {
            cardListOutput += " " + aCard.toString();

        }
        return cardListOutput;
    }

    /**
     * shuffle the deck of cards
     */
    public void shuffle() {
        ArrayList<Card> tmpDeck = new ArrayList<Card>();
        Random random = new Random();
        int randomCardIndex = 0;
        int originalSize = this.cards.size();
        for (int i = 0; i < originalSize; i++) {
            randomCardIndex = random.nextInt((this.cards.size() - 1) + 1);
            tmpDeck.add(this.cards.get(randomCardIndex));
            this.cards.remove(randomCardIndex);
        }
        this.cards = tmpDeck;
    }

    /**
     * remove one card from a deck
     * i the position of the card
     */
    public void removeCard(int i) {
        this.cards.remove(i);
    }

    /**
     * get the card
     * i the position of the card
     */
    public Card getCard(int i) {
        return this.cards.get(i);
    }

    /**
     * draw a card from the deck of card
     */
    public void drawFrom(Deck drawDeck) {
        this.cards.add(drawDeck.getCard(0));
        drawDeck.removeCard(0);
    }

    /**
     * value of the card on the hand
     */
    public int getCardsValue() {
        int totalValue = 0;
        int aces = 0;

        for (Card aCard : this.cards) {
            totalValue += aCard.getValue();
        }
        return totalValue;
    }

    /**
     * read card the text file
     */
    public void readFromFile() {
        try {
            String cardText;
            String[] arrayOfCard;

            File myObj = new File("server/file.txt");
            Scanner myReader = new Scanner(myObj);

            cardText = myReader.nextLine();
            arrayOfCard = cardText.split(",");
            for (int i = 0; i < arrayOfCard.length; i++) {
                String[] aCard = arrayOfCard[i].split("");
                if (aCard[1] == "0") {
                    this.cards.add(new Card(Suit.valueOf(aCard[1]), Value.valueOf("TEN")));
                } else {
                    switch (aCard[0]) {
                        case "2":
                            this.cards.add(new Card(Suit.valueOf(aCard[1]), Value.valueOf("TWO")));
                            break;
                        case "3":
                            this.cards.add(new Card(Suit.valueOf(aCard[1]), Value.valueOf("THREE")));
                            break;
                        case "4":
                            this.cards.add(new Card(Suit.valueOf(aCard[1]), Value.valueOf("FOUR")));
                            break;
                        case "5":
                            this.cards.add(new Card(Suit.valueOf(aCard[1]), Value.valueOf("FIVE")));
                            break;
                        case "6":
                            this.cards.add(new Card(Suit.valueOf(aCard[1]), Value.valueOf("SIX")));
                            break;
                        case "7":
                            this.cards.add(new Card(Suit.valueOf(aCard[1]), Value.valueOf("SEVEN")));
                            break;
                        case "8":
                            this.cards.add(new Card(Suit.valueOf(aCard[1]), Value.valueOf("EIGHT")));
                            break;
                        case "9":
                            this.cards.add(new Card(Suit.valueOf(aCard[1]), Value.valueOf("NINE")));
                            break;
                        case "J":
                            this.cards.add(new Card(Suit.valueOf(aCard[1]), Value.valueOf("J")));
                            break;
                        case "Q":
                            this.cards.add(new Card(Suit.valueOf(aCard[1]), Value.valueOf("Q")));
                            break;
                        case "K":
                            this.cards.add(new Card(Suit.valueOf(aCard[1]), Value.valueOf("K")));
                            break;
                        case "A":
                            this.cards.add(new Card(Suit.valueOf(aCard[1]), Value.valueOf("A")));
                            break;
                        default:
                            break;
                    }
                }
                myReader.close();

            }
        } catch (FileNotFoundException e) {
            System.out.println("An error occurred.");
            e.printStackTrace();
        }
    }

    public int getSize() {
        return cards.size();
    }
}