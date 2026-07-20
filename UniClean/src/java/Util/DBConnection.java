
package Util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String URL = "jdbc:postgresql://localhost:5432/UniClean";
    
    private static final String USER = "postgres";
    
    private static final String PASSWORD = "112354";
    
    public static Connection getConnection(){
        Connection con = null;
        try{
            Class.forName("org.postgresql.Driver");
            con = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Connected");
    }catch(ClassNotFoundException | SQLException ex){
        System.out.println(ex.getMessage());
    }
        return con;
  }
}
