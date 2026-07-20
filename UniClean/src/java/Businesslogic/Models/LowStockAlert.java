package Businesslogic.Models;

public class LowStockAlert {
    private int materialID;
    private String materialName;
    private int currentStock;
    private int reorderLevel;
    private String unit;
    private int quantityNeeded;
    private String alertLevel;

    public LowStockAlert() {}

    public LowStockAlert(int materialID, String materialName, int currentStock, 
                        int reorderLevel, String unit) {
        this.materialID = materialID;
        this.materialName = materialName;
        this.currentStock = currentStock;
        this.reorderLevel = reorderLevel;
        this.unit = unit;
        this.quantityNeeded = reorderLevel - currentStock;
        
        if (currentStock == 0) {
            this.alertLevel = "CRITICAL";
        } else if (currentStock <= reorderLevel / 2) {
            this.alertLevel = "HIGH";
        } else {
            this.alertLevel = "LOW";
        }
    }

    public int getMaterialID() { return materialID; }
    public void setMaterialID(int materialID) { this.materialID = materialID; }

    public String getMaterialName() { return materialName; }
    public void setMaterialName(String materialName) { this.materialName = materialName; }

    public int getCurrentStock() { return currentStock; }
    public void setCurrentStock(int currentStock) { this.currentStock = currentStock; }

    public int getReorderLevel() { return reorderLevel; }
    public void setReorderLevel(int reorderLevel) { this.reorderLevel = reorderLevel; }

    public String getUnit() { return unit; }
    public void setUnit(String unit) { this.unit = unit; }

    public int getQuantityNeeded() { return quantityNeeded; }
    public void setQuantityNeeded(int quantityNeeded) { this.quantityNeeded = quantityNeeded; }

    public String getAlertLevel() { return alertLevel; }
    public void setAlertLevel(String alertLevel) { this.alertLevel = alertLevel; }
}
