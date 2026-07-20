package Businesslogic.Utils;

public class Constants {
    
    // Alert Levels
    public static final String ALERT_LEVEL_CRITICAL = "CRITICAL";
    public static final String ALERT_LEVEL_HIGH = "HIGH";
    public static final String ALERT_LEVEL_LOW = "LOW";
    public static final String ALERT_LEVEL_OK = "OK";
    
    // Stock Status
    public static final String STATUS_OK = "OK";
    public static final String STATUS_LOW_STOCK = "LOW STOCK";
    public static final String STATUS_OUT_OF_STOCK = "OUT OF STOCK";
    
    // Report Types
    public static final String REPORT_TYPE_INVENTORY = "inventory";
    public static final String REPORT_TYPE_LOWSTOCK = "lowstock";
    public static final String REPORT_TYPE_ISSUANCE_HISTORY = "history";
    public static final String REPORT_TYPE_MATERIAL_USAGE = "usage";
    
    // Error Messages
    public static final String ERROR_INSUFFICIENT_STOCK = 
        "Insufficient stock available. Please check inventory levels.";
    public static final String ERROR_INVALID_QUANTITY = 
        "Invalid quantity. Quantity must be a positive integer.";
    public static final String ERROR_INVALID_MATERIAL_ID = 
        "Invalid material ID. Material ID must be a positive integer.";
    public static final String ERROR_INVALID_CLEANER_ID = 
        "Invalid cleaner ID. Cleaner ID must be a positive integer.";
    public static final String ERROR_DATABASE_ERROR = 
        "A database error occurred. Please try again later.";
    public static final String ERROR_UNEXPECTED = 
        "An unexpected error occurred. Please contact support.";
    
    // Success Messages
    public static final String SUCCESS_ISSUANCE = 
        "Material successfully issued to cleaner.";
    public static final String SUCCESS_STOCK_DEDUCTED = 
        "Stock has been automatically deducted from inventory.";
    
    // Default Pagination
    public static final int DEFAULT_PAGE_SIZE = 50;
    
    // Default Date Range for Reports (in days)
    public static final int DEFAULT_REPORT_DAYS = 30;
}
