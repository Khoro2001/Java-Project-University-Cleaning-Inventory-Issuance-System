package Businesslogic.Models;

import java.sql.Date;

public class MaterialUsageReport {
    private int materialID;
    private String materialName;
    private int totalQuantityUsed;
    private int numberOfIssuances;
    private Date startDate;
    private Date endDate;
    private String unit;
    private double averageUsagePerIssue;

    public MaterialUsageReport() {}

    public MaterialUsageReport(int materialID, String materialName, int totalQuantityUsed,
                              int numberOfIssuances, Date startDate, Date endDate, String unit) {
        this.materialID = materialID;
        this.materialName = materialName;
        this.totalQuantityUsed = totalQuantityUsed;
        this.numberOfIssuances = numberOfIssuances;
        this.startDate = startDate;
        this.endDate = endDate;
        this.unit = unit;
        this.averageUsagePerIssue = numberOfIssuances > 0 ? 
            (double) totalQuantityUsed / numberOfIssuances : 0.0;
    }

    public int getMaterialID() { return materialID; }
    public void setMaterialID(int materialID) { this.materialID = materialID; }

    public String getMaterialName() { return materialName; }
    public void setMaterialName(String materialName) { this.materialName = materialName; }

    public int getTotalQuantityUsed() { return totalQuantityUsed; }
    public void setTotalQuantityUsed(int totalQuantityUsed) { this.totalQuantityUsed = totalQuantityUsed; }

    public int getNumberOfIssuances() { return numberOfIssuances; }
    public void setNumberOfIssuances(int numberOfIssuances) { this.numberOfIssuances = numberOfIssuances; }

    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }

    public Date getEndDate() { return endDate; }
    public void setEndDate(Date endDate) { this.endDate = endDate; }

    public String getUnit() { return unit; }
    public void setUnit(String unit) { this.unit = unit; }

    public double getAverageUsagePerIssue() { return averageUsagePerIssue; }
    public void setAverageUsagePerIssue(double averageUsagePerIssue) { this.averageUsagePerIssue = averageUsagePerIssue; }
}
