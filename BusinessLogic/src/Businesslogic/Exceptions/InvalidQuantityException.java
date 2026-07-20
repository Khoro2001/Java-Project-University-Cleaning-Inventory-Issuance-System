package Businesslogic.Exceptions;

public class InvalidQuantityException extends Exception {
    private int invalidQuantity;

    public InvalidQuantityException(String message) {
        super(message);
    }

    public InvalidQuantityException(String message, int invalidQuantity) {
        super(message);
        this.invalidQuantity = invalidQuantity;
    }

    public int getInvalidQuantity() {
        return invalidQuantity;
    }
}
