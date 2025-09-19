package dao;   // Package name for Data Access Objects (DAO layer)

import model.CartItem;   // Import CartItem model class
import java.sql.*;       // Import JDBC classes
import java.util.*;      // Import utility classes (Optional, not used here)

/**
 * CartDAO handles all database operations related to the shopping cart.
 */
public class CartDAO {
    private Connection conn;  // JDBC connection object

    // Constructor: initializes DAO with a database connection
    public CartDAO(Connection conn) {
        this.conn = conn;
    }

    /**
     * Add an item to the cart.
     * If item already exists → update quantity
     * Else → insert a new record
     */
    public boolean addToCart(CartItem item) {
        // SQL to check if the item already exists in the cart
        String checkSql = "SELECT quantity FROM cart WHERE customer_id = ? AND food_id = ?";
        try (PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
            // Set customer_id and food_id in query
            checkPs.setInt(1, item.getCustomerId());
            checkPs.setInt(2, item.getFoodId());

            // Execute query to check if record exists
            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                // Case 1: Item already exists → get existing quantity
                int existingQty = rs.getInt("quantity");

                // SQL query to update quantity
                String updateSql = "UPDATE cart SET quantity = ? WHERE customer_id = ? AND food_id = ?";
                try (PreparedStatement updatePs = conn.prepareStatement(updateSql)) {
                    // Increase quantity by adding new quantity
                    updatePs.setInt(1, existingQty + item.getQuantity());
                    updatePs.setInt(2, item.getCustomerId());
                    updatePs.setInt(3, item.getFoodId());

                    // Return true if update was successful
                    return updatePs.executeUpdate() > 0;
                }
            } else {
                // Case 2: Item not found → insert new row in cart
                String insertSql = "INSERT INTO cart (customer_id, food_id, quantity) VALUES (?, ?, ?)";
                try (PreparedStatement insertPs = conn.prepareStatement(insertSql)) {
                    insertPs.setInt(1, item.getCustomerId());
                    insertPs.setInt(2, item.getFoodId());
                    insertPs.setInt(3, item.getQuantity());

                    // Return true if insert was successful
                    return insertPs.executeUpdate() > 0;
                }
            }
        } catch (SQLException e) {
            // Print error if SQL fails
            e.printStackTrace();
        }
        return false;  // Default return if failure
    }

    // TODO: You can add more methods here:
    // - getCartItems(int customerId): to fetch all items in cart
    // - clearCart(int customerId): to empty the cart
    // - removeItem(int customerId, int foodId): to delete one item
}
