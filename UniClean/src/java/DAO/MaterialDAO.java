
package DAO;

import Model.Materials;
import Util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.List;
import java.sql.ResultSet;

public class MaterialDAO {
    
    //adding material
    public boolean addMaterial(Materials material){
    
        boolean status = false;
        String sql = "INSERT INTO Materials(material_name, description, quantity_available, reorder_level, unit)"+"VALUES(?, ?, ?, ?, ?)";
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);){
            
            
            ps.setString(1, material.getMatName());
            ps.setString(2, material.getDescription());
            ps.setInt(3, material.getMatQuantity());
            ps.setInt(4, material.getReorderLevel());
            ps.setString(5, material.getUnit());
            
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
    
    public List<Materials> getAllMaterials(){
        
        List<Materials> materials = new ArrayList<>();
        
        String sql = "SELECT * from Materials";
        
        try{
            Connection con = DBConnection.getConnection();
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);
            
            while(rs.next()){
                Materials material = new Materials();
                material.setMaterialID(rs.getInt("material_id"));
                material.setMatName(rs.getString("material_name"));
                material.setDescription(rs.getString("descriotion"));
                material.setMatQuantity(rs.getInt("quantity_available"));
                material.setReorderLevel(rs.getInt("reorder_level"));
                material.setUnit(rs.getString("unit"));
                
                materials.add(material);
            }
            
        }
        catch(SQLException ex){
            System.out.println(ex.getMessage());
        }
        
        return materials;
    }
    
    public boolean updateMaterial(Materials material){
    
        boolean status = false;
        String sql = "UPDATE Materials(material_name, description, quantity_available, reorder_level, unit)"+"VALUES(?, ?, ?, ?, ?)";
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);){
            
            
            ps.setString(1, material.getMatName());
            ps.setString(2, material.getDescription());
            ps.setInt(3, material.getMatQuantity());
            ps.setInt(4, material.getReorderLevel());
            ps.setString(5, material.getUnit());
            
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
    
    public boolean deleteMaterial(Materials material){
    
        boolean status = false;
        String sql = "DELETE FROM Materials(material_id)"+"VALUES(?)";
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);){
            ps.setInt(1, material.getMaterialID());
            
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
    
    public List<Materials> searchMaterials(String keyword){
        
        List<Materials> materials = new ArrayList<>();
        
        String sql = "SELECT * from Materials WHERE material_name ILIKE?";
        
        try{
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            ps.setString(1, "%"+keyword+"%");
            
            while(rs.next()){
                Materials material = new Materials();
                material.setMaterialID(rs.getInt("material_id"));
                material.setMatName(rs.getString("material_name"));
                
                materials.add(material);
            }
            
        }
        catch(SQLException ex){
            System.out.println(ex.getMessage());
        }
        
        return materials;
    }
    
    public List<Materials> getLowStockMaterials(String keyword){
        
        List<Materials> materials = new ArrayList<>();
        
        String sql = "SELECT * from Materials WHERE material_name ILIKE?";
        
        try{
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            while(rs.next()){
                Materials material = new Materials();
                material.setMaterialID(rs.getInt("material_id"));
                material.setMatName(rs.getString("material_name"));
                
                materials.add(material);
            }
            
        }
        catch(SQLException ex){
            System.out.println(ex.getMessage());
        }
        
        return materials;
    }
    
}
