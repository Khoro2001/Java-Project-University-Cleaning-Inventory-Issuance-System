package Businesslogic.Exceptions;

public class InsufficientStockException extends Exception {
    private int materialID;
    private int requestedQuantity;
    private int availableQuantity;

    public InsufficientStockException(String message) {
        super(message);
    }

    public InsufficientStockException(String message, int materialID, int requestedQuantity, int availableQuantity) {
        super(message);
        this.materialID = materialID;
        this.requestedQuantity = requestedQuantity;
        this.availableQuantity = availableQuantity;
    }

    public int getMaterialID() {
        return materialID;
    }

    public int getRequestedQuantity() {
        return requestedQuantity;
    }

    public int getAvailableQuantity() {
        return availableQuantity;
    }
}
