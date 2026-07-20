
package DAO;

import Model.Suppliers;
import Util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.List;
import java.sql.ResultSet;
public class SupplierDAO {
    
    /*private int supplierID;
    private String suppName;
    private String suppContact;
    private String phone;
    private String email;
    private String address;*/
     //adding material
    public boolean addMaterial(Suppliers supplier){
    
        boolean status = false;
        String sql = "INSERT INTO Suppliers(supplier_name, contact_person, phone, email, address)"+"VALUES(?, ?, ?, ?, ?)";
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);){
            
            
            ps.setString(1, supplier.getSuppName());
            ps.setString(2, supplier.getSuppContact());
            ps.setString(3, supplier.getPhone());
            ps.setString(4, supplier.getEmail());
            ps.setString(5, supplier.getAddress());
            
            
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
    
    public List<Suppliers> getAllSuppliers(){
        
        List<Suppliers> suppliers = new ArrayList<>();
        
        String sql = "SELECT * from Cleaners(cleaner_id)+VALUES+(?)";
        
        try{
            Connection con = DBConnection.getConnection();
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);
            
            while(rs.next()){
                Suppliers supplier = new Suppliers();
            supplier.setSupplierID(rs.getInt("supplier_id"));
            supplier.setSuppName(rs.getString("supplier_name"));
            supplier.setSuppContact(rs.getString("ontact_person"));
            supplier.setPhone(rs.getString("phone"));
            supplier.setEmail(rs.getString("email"));
            supplier.setAddress(rs.getString("address"));
                
                suppliers.add(supplier);
            }
            
        }
        catch(SQLException ex){
            System.out.println(ex.getMessage());
        }
        
        return suppliers;
    }
    
    public boolean updateSupplier(Suppliers supplier){
    
        boolean status = false;
        String sql = "UPDATE Cleaners(supplier_name, contact_person, phone, email, address)"+"VALUES(?, ?, ?, ?, ?)";
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);){
            
            
            ps.setString(1, supplier.getSuppName());
            ps.setString(2, supplier.getSuppContact());
            ps.setString(3, supplier.getPhone());
            ps.setString(4, supplier.getEmail());
            ps.setString(5, supplier.getAddress());
            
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
    
    public boolean deleteCleaners(Suppliers supplier){
    
        boolean status = false;
        String sql = "DELETE FROM Suppliers(supplier_id)"+"VALUES(?)";
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);){
            ps.setInt(1, supplier.getSupplierID());
            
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
    
    public List<Suppliers> searchSuppliers(String keyword){
        
        List<Suppliers> suppliers = new ArrayList<>();
        
        String sql = "SELECT * from Materials WHERE material_name ILIKE?";
        
        try{
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            ps.setString(1, "%"+keyword+"%");
            
            while(rs.next()){
                Suppliers supplier = new Suppliers();
                supplier.setSupplierID(rs.getInt("supplier_id"));
                supplier.setSuppName(rs.getString("supplier_name"));
                
                suppliers.add(supplier);
            }
            
        }
        catch(SQLException ex){
            System.out.println(ex.getMessage());
        }
        
        return suppliers;
    }
    
}
