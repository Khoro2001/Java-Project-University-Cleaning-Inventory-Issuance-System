
package DAO;

import Model.Issuance;
import Util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.List;
import java.sql.ResultSet;

public class IssuanceDAO {
    
    public boolean issueStock(int materialID, int cleanerID, int quantityIssued) throws SQLException, Exception{
        Connection con = null;
        
        try{
            con = DBConnection.getConnection();
            con.setAutoCommit(false);
            
            String stocksql = "SELECT quantity_available FROM Materials WHERE (material_id)=(?) FOR UPDATE";
            
            PreparedStatement checkStock = con.prepareStatement(stocksql);
            checkStock.setInt(1, materialID);
            ResultSet rs = checkStock.executeQuery();
            
            if(rs.next()){
                int available = rs.getInt("quantity_available");
                if(quantityIssued>available){
                    con.rollback();
                    return false;
                }
            }
            
            String deductSql= "UPDATE Materials SET quantity_available = quantity_available - ? WHERE material_id = ?";
            PreparedStatement deduct = con.prepareStatement(deductSql);
            
            deduct.setInt(1,quantityIssued);
            deduct.setInt(2, materialID);
            
            deduct.executeUpdate();
            
            String historysql = "INSERT INTO Issuances WHERE (issuance_id, material_id, cleaner_id, quantity_issued, issue_date) VALUES (?,?,?, CURRENT_DATE)";
            PreparedStatement issue = con.prepareStatement(historysql);
            
            issue.setInt(1, materialID);
            issue.setInt(2, cleanerID);
            issue.setInt(3, quantityIssued);
            
            issue.executeUpdate();
            
            return true;
            
        }
        catch(SQLException ex){
        try {if(con != null)
            con.rollback();
        } catch(SQLException ignored)
        {}        
        ex.getMessage();
            
        }
        return false;
    }
    
}
