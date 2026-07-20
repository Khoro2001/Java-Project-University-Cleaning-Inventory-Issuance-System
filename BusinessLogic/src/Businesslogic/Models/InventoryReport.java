package Businesslogic.Models;

public class InventoryReport {
    private int materialID;
    private String materialName;
    private String description;
    private int currentStock;
    private int reorderLevel;
    private String unit;
    private String status;

    public InventoryReport() {}

    public InventoryReport(int materialID, String materialName, String description, 
                          int currentStock, int reorderLevel, String unit, String status) {
        this.materialID = materialID;
        this.materialName = materialName;
        this.description = description;
        this.currentStock = currentStock;
        this.reorderLevel = reorderLevel;
        this.unit = unit;
        this.status = status;
    }

    public int getMaterialID() { return materialID; }
    public void setMaterialID(int materialID) { this.materialID = materialID; }

    public String getMaterialName() { return materialName; }
    public void setMaterialName(String materialName) { this.materialName = materialName; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public int getCurrentStock() { return currentStock; }
    public void setCurrentStock(int currentStock) { this.currentStock = currentStock; }

    public int getReorderLevel() { return reorderLevel; }
    public void setReorderLevel(int reorderLevel) { this.reorderLevel = reorderLevel; }

    public String getUnit() { return unit; }
    public void setUnit(String unit) { this.unit = unit; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
