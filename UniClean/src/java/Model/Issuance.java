
package Model;

import java.sql.Date;

public class Issuance {
    
    private int issuanceID;
    private int materialID;
    private int cleanerID;
    private int quantityIssued;
    private Date issueDate;
    
    public Issuance(){}
    
    public Issuance(int issuanceID, int materialID, int cleanerID, int quantityIssued, Date issueDate) {
        this.issuanceID = issuanceID;
        this.materialID = materialID;
        this.cleanerID = cleanerID;
        this.quantityIssued = quantityIssued;
        this.issueDate = issueDate;
    }

    public int getIssuanceID() {
        return issuanceID;
    }

    public void setIssuanceID(int issuanceID) {
        this.issuanceID = issuanceID;
    }

    public int getMaterialID() {
        return materialID;
    }

    public void setMaterialID(int materialID) {
        this.materialID = materialID;
    }

    public int getCleanerID() {
        return cleanerID;
    }

    public void setCleanerID(int cleanerID) {
        this.cleanerID = cleanerID;
    }

    public int getQuantityIssued() {
        return quantityIssued;
    }

    public void setQuantityIssued(int quantityIssued) {
        this.quantityIssued = quantityIssued;
    }

    public Date getIssueDate() {
        return issueDate;
    }

    public void setIssueDate(Date issueDate) {
        this.issueDate = issueDate;
    }
    
    
}
