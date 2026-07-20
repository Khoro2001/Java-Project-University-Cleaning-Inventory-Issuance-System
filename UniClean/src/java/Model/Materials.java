
package Model;


public class Materials {
    private int materialID;
    private String matName;
    private String description;
    private int matQuantity;
    private int recorderLevel;
    private String unit;
    
    public Materials(){}

    public Materials(int materialID, String matName, String description, int matQuantity, int reorderLevel, String unit) {
        this.materialID = materialID;
        this.matName = matName;
        this.description = description;
        this.matQuantity = matQuantity;
        this.recorderLevel = reorderLevel;
        this.unit = unit;
    }

    public int getMaterialID() {
        return materialID;
    }

    public void setMaterialID(int materialID) {
        this.materialID = materialID;
    }

    public String getMatName(String string) {
        return matName;
    }

    public void setMatName(String matName) {
        this.matName = matName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public int getMatQuantity() {
        return matQuantity;
    }

    public void setMatQuantity(int matQuantity) {
        this.matQuantity = matQuantity;
    }

    public int getReorderLevel() {
        return recorderLevel;
    }

    public void setReorderLevel(int recorderLevel) {
        this.recorderLevel = recorderLevel;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public String getMatName() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    
    
}
