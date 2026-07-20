package Businesslogic.DAO;

import Businesslogic.Exceptions.InsufficientStockException;
import Businesslogic.Exceptions.InvalidQuantityException;
import Businesslogic.Models.IssuanceHistory;
import Businesslogic.Models.MaterialUsageReport;
import Util.DBConnection;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class IssuanceBusinessDAO {
    
    public boolean issueStockWithValidation(int materialID, int cleanerID, int quantityIssued) 
            throws SQLException, InsufficientStockException, InvalidQuantityException {
        
        if (quantityIssued <= 0) {
            throw new InvalidQuantityException("Quantity must be a positive integer", quantityIssued);
        }
        
        InventoryDAO inventoryDAO = new InventoryDAO();
        int currentStock = inventoryDAO.getCurrentStock(materialID);
        
        if (currentStock < quantityIssued) {
            throw new InsufficientStockException(
                "Insufficient stock. Available: " + currentStock + ", Requested: " + quantityIssued,
                materialID,
                quantityIssued,
                currentStock
            );
        }
        
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);
            
            String deductSql = "UPDATE \"Materials\" SET quantity_available = quantity_available - ? " +
                              "WHERE material_id = ?";
            
            try (PreparedStatement deductStmt = con.prepareStatement(deductSql)) {
                deductStmt.setInt(1, quantityIssued);
                deductStmt.setInt(2, materialID);
                
                int deductedRows = deductStmt.executeUpdate();
                if (deductedRows <= 0) {
                    con.rollback();
                    throw new SQLException("Failed to deduct stock");
                }
            }
            
            String insertIssuanceSql = "INSERT INTO \"Issuances\" (material_id, cleaner_id, quantity_issued, issue_date) " +
                                      "VALUES (?, ?, ?, CURRENT_DATE)";
            
            try (PreparedStatement insertStmt = con.prepareStatement(insertIssuanceSql)) {
                insertStmt.setInt(1, materialID);
                insertStmt.setInt(2, cleanerID);
                insertStmt.setInt(3, quantityIssued);
                
                int insertedRows = insertStmt.executeUpdate();
                if (insertedRows <= 0) {
                    con.rollback();
                    throw new SQLException("Failed to record issuance");
                }
            }
            
            con.commit();
            return true;
            
        } catch (SQLException | InsufficientStockException | InvalidQuantityException e) {
            if (con != null) {
                try {
                    con.rollback();
                } catch (SQLException rollbackEx) {
                    System.err.println("Rollback error: " + rollbackEx.getMessage());
                }
            }
            System.err.println("Error in issueStockWithValidation: " + e.getMessage());
            throw e;
        } finally {
            if (con != null) {
                try {
                    con.close();
                } catch (SQLException e) {
                    System.err.println("Error closing connection: " + e.getMessage());
                }
            }
        }
    }

    public List<IssuanceHistory> getIssuanceHistory() throws SQLException {
        List<IssuanceHistory> history = new ArrayList<>();
        String sql = "SELECT i.issuance_id, m.material_name, c.first_name, c.last_name, " +
                     "i.quantity_issued, i.issue_date, m.unit " +
                     "FROM \"Issuances\" i " +
                     "JOIN \"Materials\" m ON i.material_id = m.material_id " +
                     "JOIN \"Cleaners\" c ON i.cleaner_id = c.cleaner_id " +
                     "ORDER BY i.issue_date DESC";
        
        try (Connection con = DBConnection.getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                String cleanerName = rs.getString("first_name") + " " + rs.getString("last_name");
                IssuanceHistory record = new IssuanceHistory(
                    rs.getInt("issuance_id"),
                    rs.getString("material_name"),
                    cleanerName,
                    rs.getInt("quantity_issued"),
                    rs.getDate("issue_date"),
                    rs.getString("unit")
                );
                history.add(record);
            }
        } catch (SQLException e) {
            System.err.println("Error in getIssuanceHistory: " + e.getMessage());
            throw e;
        }
        
        return history;
    }

    public List<IssuanceHistory> getIssuanceHistoryByDateRange(Date startDate, Date endDate) 
            throws SQLException {
        List<IssuanceHistory> history = new ArrayList<>();
        String sql = "SELECT i.issuance_id, m.material_name, c.first_name, c.last_name, " +
                     "i.quantity_issued, i.issue_date, m.unit " +
                     "FROM \"Issuances\" i " +
                     "JOIN \"Materials\" m ON i.material_id = m.material_id " +
                     "JOIN \"Cleaners\" c ON i.cleaner_id = c.cleaner_id " +
                     "WHERE i.issue_date BETWEEN ? AND ? " +
                     "ORDER BY i.issue_date DESC";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setDate(1, startDate);
            ps.setDate(2, endDate);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                String cleanerName = rs.getString("first_name") + " " + rs.getString("last_name");
                IssuanceHistory record = new IssuanceHistory(
                    rs.getInt("issuance_id"),
                    rs.getString("material_name"),
                    cleanerName,
                    rs.getInt("quantity_issued"),
                    rs.getDate("issue_date"),
                    rs.getString("unit")
                );
                history.add(record);
            }
        } catch (SQLException e) {
            System.err.println("Error in getIssuanceHistoryByDateRange: " + e.getMessage());
            throw e;
        }
        
        return history;
    }

    public List<IssuanceHistory> getIssuanceHistoryByMaterial(int materialID) 
            throws SQLException {
        List<IssuanceHistory> history = new ArrayList<>();
        String sql = "SELECT i.issuance_id, m.material_name, c.first_name, c.last_name, " +
                     "i.quantity_issued, i.issue_date, m.unit " +
                     "FROM \"Issuances\" i " +
                     "JOIN \"Materials\" m ON i.material_id = m.material_id " +
                     "JOIN \"Cleaners\" c ON i.cleaner_id = c.cleaner_id " +
                     "WHERE i.material_id = ? " +
                     "ORDER BY i.issue_date DESC";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, materialID);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                String cleanerName = rs.getString("first_name") + " " + rs.getString("last_name");
                IssuanceHistory record = new IssuanceHistory(
                    rs.getInt("issuance_id"),
                    rs.getString("material_name"),
                    cleanerName,
                    rs.getInt("quantity_issued"),
                    rs.getDate("issue_date"),
                    rs.getString("unit")
                );
                history.add(record);
            }
        } catch (SQLException e) {
            System.err.println("Error in getIssuanceHistoryByMaterial: " + e.getMessage());
            throw e;
        }
        
        return history;
    }

    public List<MaterialUsageReport> getMaterialUsageReport(Date startDate, Date endDate) 
            throws SQLException {
        List<MaterialUsageReport> usageReports = new ArrayList<>();
        String sql = "SELECT m.material_id, m.material_name, SUM(i.quantity_issued) AS total_used, " +
                     "COUNT(i.issuance_id) AS num_issuances, m.unit " +
                     "FROM \"Materials\" m " +
                     "LEFT JOIN \"Issuances\" i ON m.material_id = i.material_id " +
                     "AND i.issue_date BETWEEN ? AND ? " +
                     "GROUP BY m.material_id, m.material_name, m.unit " +
                     "ORDER BY total_used DESC NULLS LAST";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setDate(1, startDate);
            ps.setDate(2, endDate);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                MaterialUsageReport report = new MaterialUsageReport(
                    rs.getInt("material_id"),
                    rs.getString("material_name"),
                    rs.getInt("total_used") > 0 ? rs.getInt("total_used") : 0,
                    rs.getInt("num_issuances"),
                    startDate,
                    endDate,
                    rs.getString("unit")
                );
                usageReports.add(report);
            }
        } catch (SQLException e) {
            System.err.println("Error in getMaterialUsageReport: " + e.getMessage());
            throw e;
        }
        
        return usageReports;
    }

    public MaterialUsageReport getMaterialUsageReportForMaterial(int materialID, Date startDate, Date endDate) 
            throws SQLException {
        String sql = "SELECT m.material_id, m.material_name, SUM(i.quantity_issued) AS total_used, " +
                     "COUNT(i.issuance_id) AS num_issuances, m.unit " +
                     "FROM \"Materials\" m " +
                     "LEFT JOIN \"Issuances\" i ON m.material_id = i.material_id " +
                     "AND i.issue_date BETWEEN ? AND ? " +
                     "WHERE m.material_id = ? " +
                     "GROUP BY m.material_id, m.material_name, m.unit";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setDate(1, startDate);
            ps.setDate(2, endDate);
            ps.setInt(3, materialID);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return new MaterialUsageReport(
                    rs.getInt("material_id"),
                    rs.getString("material_name"),
                    rs.getInt("total_used") > 0 ? rs.getInt("total_used") : 0,
                    rs.getInt("num_issuances"),
                    startDate,
                    endDate,
                    rs.getString("unit")
                );
            }
        } catch (SQLException e) {
            System.err.println("Error in getMaterialUsageReportForMaterial: " + e.getMessage());
            throw e;
        }
        
        return null;
    }
}
