package Businesslogic.Models;

import java.sql.Date;

public class IssuanceHistory {
    private int issuanceID;
    private String materialName;
    private String cleanerName;
    private int quantityIssued;
    private Date issueDate;
    private String unit;

    public IssuanceHistory() {}

    public IssuanceHistory(int issuanceID, String materialName, String cleanerName, 
                          int quantityIssued, Date issueDate, String unit) {
        this.issuanceID = issuanceID;
        this.materialName = materialName;
        this.cleanerName = cleanerName;
        this.quantityIssued = quantityIssued;
        this.issueDate = issueDate;
        this.unit = unit;
    }

    public int getIssuanceID() { return issuanceID; }
    public void setIssuanceID(int issuanceID) { this.issuanceID = issuanceID; }

    public String getMaterialName() { return materialName; }
    public void setMaterialName(String materialName) { this.materialName = materialName; }

    public String getCleanerName() { return cleanerName; }
    public void setCleanerName(String cleanerName) { this.cleanerName = cleanerName; }

    public int getQuantityIssued() { return quantityIssued; }
    public void setQuantityIssued(int quantityIssued) { this.quantityIssued = quantityIssued; }

    public Date getIssueDate() { return issueDate; }
    public void setIssueDate(Date issueDate) { this.issueDate = issueDate; }

    public String getUnit() { return unit; }
    public void setUnit(String unit) { this.unit = unit; }
}
