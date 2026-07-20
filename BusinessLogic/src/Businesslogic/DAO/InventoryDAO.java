package Businesslogic.DAO;

import Businesslogic.Exceptions.InsufficientStockException;
import Businesslogic.Exceptions.InvalidQuantityException;
import Businesslogic.Models.InventoryReport;
import Businesslogic.Models.LowStockAlert;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class InventoryDAO {
    
    private static final String URL = "jdbc:postgresql://localhost:5432/UniClean";
    private static final String USER = "postgres";
    private static final String PASSWORD = "112354";
    
    private Connection getConnection() throws SQLException {
        try {
            Class.forName("org.postgresql.Driver");
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
            throw new SQLException("PostgreSQL driver not found", e);
        }
    }
    
    public List<InventoryReport> getInventoryReport() throws SQLException {
        List<InventoryReport> reports = new ArrayList<>();
        String sql = "SELECT material_id, material_name, description, quantity_available, " +
                     "reorder, unit FROM \"Materials\" ORDER BY material_name";
        
        try (Connection con = getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                int materialID = rs.getInt("material_id");
                String materialName = rs.getString("material_name");
                String description = rs.getString("description");
                int currentStock = rs.getInt("quantity_available");
                int reorderLevel = rs.getInt("reorder");
                String unit = rs.getString("unit");
                
                String status = currentStock < reorderLevel ? "LOW STOCK" : "OK";
                
                InventoryReport report = new InventoryReport(materialID, materialName, 
                    description, currentStock, reorderLevel, unit, status);
                reports.add(report);
            }
        } catch (SQLException e) {
            System.err.println("Error in getInventoryReport: " + e.getMessage());
            throw e;
        }
        
        return reports;
    }

    public List<LowStockAlert> getLowStockItems() throws SQLException {
        List<LowStockAlert> alerts = new ArrayList<>();
        String sql = "SELECT material_id, material_name, quantity_available, reorder, unit " +
                     "FROM \"Materials\" WHERE quantity_available < reorder " +
                     "ORDER BY quantity_available ASC";
        
        try (Connection con = getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                LowStockAlert alert = new LowStockAlert(
                    rs.getInt("material_id"),
                    rs.getString("material_name"),
                    rs.getInt("quantity_available"),
                    rs.getInt("reorder"),
                    rs.getString("unit")
                );
                alerts.add(alert);
            }
        } catch (SQLException e) {
            System.err.println("Error in getLowStockItems: " + e.getMessage());
            throw e;
        }
        
        return alerts;
    }

    public LowStockAlert checkAndFlagLowStock(int materialID) throws SQLException {
        String sql = "SELECT material_id, material_name, quantity_available, reorder, unit " +
                     "FROM \"Materials\" WHERE material_id = ?";
        
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, materialID);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                int currentStock = rs.getInt("quantity_available");
                int reorderLevel = rs.getInt("reorder");
                
                if (currentStock < reorderLevel) {
                    return new LowStockAlert(
                        rs.getInt("material_id"),
                        rs.getString("material_name"),
                        currentStock,
                        reorderLevel,
                        rs.getString("unit")
                    );
                }
            }
        } catch (SQLException e) {
            System.err.println("Error in checkAndFlagLowStock: " + e.getMessage());
            throw e;
        }
        
        return null;
    }

    public int getCurrentStock(int materialID) throws SQLException {
        String sql = "SELECT quantity_available FROM \"Materials\" WHERE material_id = ?";
        
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, materialID);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return rs.getInt("quantity_available");
            }
        } catch (SQLException e) {
            System.err.println("Error in getCurrentStock: " + e.getMessage());
            throw e;
        }
        
        return -1;
    }

    public int getReorderLevel(int materialID) throws SQLException {
        String sql = "SELECT reorder FROM \"Materials\" WHERE material_id = ?";
        
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, materialID);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return rs.getInt("reorder");
            }
        } catch (SQLException e) {
            System.err.println("Error in getReorderLevel: " + e.getMessage());
            throw e;
        }
        
        return -1;
    }

    public void deductStock(int materialID, int quantity) throws SQLException, 
            InsufficientStockException, InvalidQuantityException {
        
        if (quantity <= 0) {
            throw new InvalidQuantityException("Quantity must be a positive integer", quantity);
        }
        
        int currentStock = getCurrentStock(materialID);
        
        if (currentStock < quantity) {
            throw new InsufficientStockException(
                "Insufficient stock available for material ID: " + materialID,
                materialID,
                quantity,
                currentStock
            );
        }
        
        String sql = "UPDATE \"Materials\" SET quantity_available = quantity_available - ? " +
                     "WHERE material_id = ?";
        
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            con.setAutoCommit(false);
            ps.setInt(1, quantity);
            ps.setInt(2, materialID);
            
            int rows = ps.executeUpdate();
            
            if (rows <= 0) {
                con.rollback();
                throw new SQLException("Failed to deduct stock for material ID: " + materialID);
            }
            
            con.commit();
        } catch (SQLException e) {
            System.err.println("Error in deductStock: " + e.getMessage());
            throw e;
        }
    }

    public boolean isStockAvailable(int materialID, int requestedQuantity) 
            throws SQLException {
        try {
            int available = getCurrentStock(materialID);
            return available >= requestedQuantity;
        } catch (SQLException e) {
            System.err.println("Error checking stock availability: " + e.getMessage());
            throw e;
        }
    }
}
