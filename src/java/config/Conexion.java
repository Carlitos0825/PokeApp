/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package config;
import java.sql.*;
/**
 *
 * @author ortiz
 */
public class Conexion {
        public static Connection getConexion() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Usamos la base de datos poke_app que creaste en XAMPP
            return DriverManager.getConnection("jdbc:mysql://localhost:3306/poke_app", "root", "");
        } catch (Exception e) {
            return null;
        }
    }
}
