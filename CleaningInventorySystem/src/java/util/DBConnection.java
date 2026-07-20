/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package util;

import java.sql.*;

/**
 *
 * @author tanya
 */
public class DBConnection {
    private static final String URL = "jdbc:postgresql://localhost:5432/cleaningdb";
    private static final String USER = "postgres";
    private static final String PASS = "admin";
    
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
