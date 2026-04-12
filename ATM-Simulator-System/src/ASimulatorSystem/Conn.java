package ASimulatorSystem;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

import javax.swing.JOptionPane;

public class Conn{
    Connection c;
    Statement s;
    public Conn(){  
        try{  
            Class.forName("com.mysql.cj.jdbc.Driver");  
            String url = System.getProperty("db.url", System.getenv().getOrDefault("DB_URL", "jdbc:mysql://localhost:3306/bankmanagementsystem?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC"));
            String user = System.getProperty("db.user", System.getenv().getOrDefault("DB_USER", "root"));
            String password = System.getProperty("db.password", System.getenv().getOrDefault("DB_PASSWORD", "root"));
            c =DriverManager.getConnection(url, user, password);    
            s =c.createStatement(); 
        
            
        }catch(Exception e){
            JOptionPane.showMessageDialog(null, "Database connection failed:\n" + e.getMessage());
            throw new IllegalStateException("Database connection failed", e);
        }  
    }

    public static void main(String[] args) {
        Conn conn = new Conn();
        if (conn.c != null) {
            System.out.println("Connected Successfully!");
        }
    }
}  
