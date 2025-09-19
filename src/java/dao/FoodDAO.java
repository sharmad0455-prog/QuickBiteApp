package dao;

import model.FoodItem;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FoodDAO {
    private Connection conn;  // Database connection object

    // Constructor to initialize DB connection
    public FoodDAO(Connection conn) {
        this.conn = conn;
    }

    // Fetch all food items from the database
    public List<FoodItem> getAllFood() {
        List<FoodItem> list = new ArrayList<>();
        String sql = "SELECT * FROM food_items"; // SQL query to fetch all food items

        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            // Loop through all rows in the result set
            while (rs.next()) {
                FoodItem item = new FoodItem();

                // Set values from database into FoodItem object
                item.setId(rs.getInt("id"));
                item.setName(rs.getString("name"));
                item.setDescription(rs.getString("description"));
                item.setPrice(rs.getDouble("price"));

                // Handle image path (set default if not available)
                String imgPath = rs.getString("image_path");
                if (imgPath == null || imgPath.trim().isEmpty()) {
                    imgPath = "default.jpg";  // Use default image if none set
                } else {
                    imgPath = imgPath.trim().toLowerCase(); // Clean and normalize path
                }
                item.setImagePath(imgPath);

                // Add the food item to the list
                list.add(item);
            }

        } catch (SQLException e) {
            e.printStackTrace(); // Print error details if query fails
        }
        return list; // Return the list of food items
    }

    // Fetch a single food item by its ID
    public FoodItem getFoodById(int id) {
        String sql = "SELECT * FROM food_items WHERE id = ?"; // SQL query with placeholder
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id); // Set the ID in the query

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    FoodItem item = new FoodItem();

                    // Set values from database into FoodItem object
                    item.setId(rs.getInt("id"));
                    item.setName(rs.getString("name"));
                    item.setDescription(rs.getString("description"));
                    item.setPrice(rs.getDouble("price"));

                    // Handle image path
                    String imgPath = rs.getString("image_path");
                    if (imgPath == null || imgPath.trim().isEmpty()) {
                        imgPath = "default.jpg"; // Default if not set
                    } else {
                        imgPath = imgPath.trim().toLowerCase();
                    }
                    item.setImagePath(imgPath);

                    return item; // Return the food item if found
                }
            }
        } catch (SQLException e) {
            e.printStackTrace(); // Print error if query fails
        }
        return null; // Return null if no food found with given ID
    }
}
