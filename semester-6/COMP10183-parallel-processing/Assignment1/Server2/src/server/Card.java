package server;

public class Card {
    private final Suit suit;
    private final Value value;
    public Card(Suit suit, Value value){
        this.value = value;
        this.suit = suit;
    }

    public String toString(){
        return "{" + this.suit.getSuit() + ":" + this.value.getValue() + "}";
    }
    public int getValue(){
        return this.value.getValue();
    }
    public Suit getSuit(){
        return this.suit;
    }
}