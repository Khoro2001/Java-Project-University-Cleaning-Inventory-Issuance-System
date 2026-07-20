
package DAO;

import Model.Cleaners;
import Util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.List;
import java.sql.ResultSet;
//import javax.lang.model.util.Types;
public class CleanerDAO {
    
    //adding material
    public boolean addCleaner(Cleaners cleaner){
    
        boolean status = false;
        String sql = "INSERT INTO Cleaners(first_name, last_name, phone, department)"+"VALUES(?, ?, ?, ?)";
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);){
            
            
            ps.setString(1, cleaner.getFirstName());
            ps.setString(2, cleaner.getLastName());
            ps.setString(3, cleaner.getContact());
            ps.setString(4, cleaner.getDepartment());
            
            if(cleaner.getDepartment() != null){
                ps.setString(5, cleaner.getDepartment());
            }else{
                //ps.setNull(5, Types.STRING);
            }
            
            int rows =  ps.executeUpdate();
            
            if(rows>0){
                status = true;
            }
            ps.close();
            con.close();
        }
        catch(SQLException ex){
            System.out.println(ex.getMessage());
        }
        
        return status;
    
    }
    
    public List<Cleaners> getAllCleaners(){
        
        List<Cleaners> cleaners = new ArrayList<>();
        
        String sql = "SELECT * from Cleaners(cleaner_id)+VALUES+(?)";
        
        try{
            Connection con = DBConnection.getConnection();
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);
            
            while(rs.next()){
                Cleaners cleaner = new Cleaners();
            cleaner.setCleanerID(rs.getInt("cleaner_id"));
            cleaner.setFirstName(rs.getString("first_name"));
            cleaner.setLastName(rs.getString("lastname"));
            cleaner.setContact(rs.getString("phone"));
            cleaner.setDepartment(rs.getString("department"));
                
                cleaners.add(cleaner);
            }
            
        }
        catch(SQLException ex){
            System.out.println(ex.getMessage());
        }
        
        return cleaners;
    }
    
    public boolean updateCleaner(Cleaners cleaner){
    
        boolean status = false;
        String sql = "UPDATE Cleaners(first_name, last_name, phone, department)"+"VALUES(?, ?, ?, ?)";
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);){
            
            
            ps.setString(1, cleaner.getFirstName());
            ps.setString(2, cleaner.getLastName());
            ps.setString(3, cleaner.getContact());
            ps.setString(4, cleaner.getDepartment());
            
            int rows =  ps.executeUpdate();
            
            if(rows>0){
                status = true;
            }
            ps.close();
            con.close();
        }
        catch(SQLException ex){
            System.out.println(ex.getMessage());
        }
        
        return status;
    
    }
    
    public boolean deleteCleaners(Cleaners cleaner){
    
        boolean status = false;
        String sql = "DELETE FROM Cleaners(cleaner_id)"+"VALUES(?)";
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);){
            ps.setInt(1, cleaner.getCleanerID());
            
            int rows =  ps.executeUpdate();
            
            if(rows>0){
                status = true;
            }
            ps.close();
            con.close();
        }
        catch(SQLException ex){
            System.out.println(ex.getMessage());
        }
        
        return status;
    
    }
    
    public List<Cleaners> searchCleaners(String keyword){
        
        List<Cleaners> cleaners = new ArrayList<>();
        
        String sql = "SELECT * from Materials WHERE material_name ILIKE?";
        
        try{
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            ps.setString(1, "%"+keyword+"%");
            
            while(rs.next()){
                Cleaners cleaner = new Cleaners();
                cleaner.setCleanerID(rs.getInt("cleaners_id"));
                cleaner.setFirstName(rs.getString("first_name"));
                
                cleaners.add(cleaner);
            }
            
        }
        catch(SQLException ex){
            System.out.println(ex.getMessage());
        }
        
        return cleaners;
    }
    
    
}
