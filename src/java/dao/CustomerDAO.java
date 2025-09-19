package dao;

import model.Customer;
import java.sql.*;

public class CustomerDAO {
    private Connection conn;

    // Constructor: accepts a database connection and stores it for later use
    public CustomerDAO(Connection conn) {
        this.conn = conn;
    }

    // Method to register a new customer into the database
    public boolean registerCustomer(Customer customer) {
        // SQL query for inserting a new customer record
        String sql = "INSERT INTO customers (name, email, password) VALUES (?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            // Set values for the placeholders in SQL query
            ps.setString(1, customer.getName());
            ps.setString(2, customer.getEmail());
            ps.setString(3, customer.getPassword());

            // Execute the query and return true if at least one row was inserted
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace(); // Print error details if something goes wrong
            return false;
        }
    }

    // Method to log in a customer by checking email and password
    public Customer loginCustomer(String email, String password) {
        // SQL query to find a customer with given email and password
        String sql = "SELECT * FROM customers WHERE email = ? AND password = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            // Set values for email and password in the query
            ps.setString(1, email);
            ps.setString(2, password);

            // Execute the query
            ResultSet rs = ps.executeQuery();

            // If a matching record is found, create a Customer object and return it
            if (rs.next()) {
                Customer c = new Customer();
                c.setName(rs.getString("name"));
                c.setEmail(rs.getString("email"));
                c.setPassword(rs.getString("password"));
                return c; // Successfully logged in
            }
        } catch (SQLException e) {
            e.printStackTrace(); // Print error details if login fails
        }
        return null; // No customer found with given credentials
    }
}
