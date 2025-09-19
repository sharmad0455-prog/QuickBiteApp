package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

/**
 * OrderDAO handles placing and buying orders in the database.
 * It requires a database connection to execute SQL queries.
 * 
 * Author: Deepika
 */
public class OrderDAO {
    private Connection conn; // Database connection

    // Constructor to initialize with a database connection
    public OrderDAO(Connection conn) {
        this.conn = conn;
    }

    /**
     * Place an order for a customer (without selecting items immediately).
     * Example use: when customer adds items to cart, then checks out.
     * 
     * @param customerId ID of the customer placing the order
     * @return true if the order is placed successfully, false otherwise
     */
    public boolean placeOrder(int customerId) {
        String sql = "INSERT INTO orders (customer_id, status) VALUES (?, 'PENDING')";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            return ps.executeUpdate() > 0; // return true if insertion is successful
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Directly buy a food item (Buy Now functionality).
     * This immediately creates an order with food item and quantity.
     * 
     * @param customerId ID of the customer buying
     * @param foodId ID of the food item being bought
     * @param quantity Quantity of the food item
     * @return true if the buy operation is successful, false otherwise
     */
    public boolean buyNow(int customerId, int foodId, int quantity) {
        String sql = "INSERT INTO orders (customer_id, food_id, quantity, status) VALUES (?, ?, ?, 'CONFIRMED')";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            ps.setInt(2, foodId);
            ps.setInt(3, quantity);
            return ps.executeUpdate() > 0; // return true if insertion is successful
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
