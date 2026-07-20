package Businesslogic.Utils;

public class ValidationUtils {
    
    public static boolean isValidQuantity(int quantity) {
        return quantity > 0;
    }
    
    public static boolean isValidMaterialID(int materialID) {
        return materialID > 0;
    }
    
    public static boolean isValidCleanerID(int cleanerID) {
        return cleanerID > 0;
    }
    
    public static String getQuantityErrorMessage(int quantity) {
        if (quantity <= 0) {
            return "Quantity must be a positive integer. Provided: " + quantity;
        }
        return null;
    }
    
    public static String getIDErrorMessage(int id, String idType) {
        if (id <= 0) {
            return idType + " must be a positive integer. Provided: " + id;
        }
        return null;
    }
}
