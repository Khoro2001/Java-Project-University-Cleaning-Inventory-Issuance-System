package Businesslogic.Utils;

import java.sql.Date;
import java.time.LocalDate;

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
    
    public static boolean isValidDateRange(Date startDate, Date endDate) {
        if (startDate == null || endDate == null) {
            return false;
        }
        return !startDate.after(endDate);
    }
    
    public static String getDateRangeErrorMessage(Date startDate, Date endDate) {
        if (!isValidDateRange(startDate, endDate)) {
            return "Invalid date range. Start date must be before or equal to end date.";
        }
        return null;
    }
    
    public static Date getCurrentDate() {
        return Date.valueOf(LocalDate.now());
    }
    
    public static Date getDateDaysAgo(int days) {
        return Date.valueOf(LocalDate.now().minusDays(days));
    }
}
