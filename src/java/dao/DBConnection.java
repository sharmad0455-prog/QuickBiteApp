package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // MySQL 8+
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/quickbite_db", // ✅ your DB name here
                "root",                                      // ✅ your MySQL username
                "123456"                                           // ✅ your MySQL password
            );
        } catch (Exception e) {
            e.printStackTrace();  // Important: logs error
        }
        return con;
    }
}
