package server;

public enum Suit {
    C("Clubs"), D("Diamonds"), S("Spades"), H("Hearts");

    private final String suit;

    private Suit(String suit) {
        this.suit = suit;
    }

    public String getSuit() {
        return suit;
    }
}