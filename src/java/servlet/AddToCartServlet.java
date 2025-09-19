package servlet;

import model.User;
import model.CartItem;  // Make sure CartItem model exists with required fields and getters/setters

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if(user == null) {
            response.sendRedirect("home.jsp?msg=Please login first");
            return;
        }

        String foodIdStr = request.getParameter("foodId");
        if(foodIdStr == null) {
            response.sendRedirect("menu.jsp?msg=Invalid food item");
            return;
        }

        int foodId;
        try {
            foodId = Integer.parseInt(foodIdStr);
        } catch(NumberFormatException e) {
            response.sendRedirect("menu.jsp?msg=Invalid food item id");
            return;
        }

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/quickbite_db", "root", "123456");

            // Fetch food item details
            String foodSql = "SELECT name, price, image_path FROM food_items WHERE id = ?";
            ps = conn.prepareStatement(foodSql);
            ps.setInt(1, foodId);
            rs = ps.executeQuery();

            if(!rs.next()) {
                response.sendRedirect("menu.jsp?msg=Food item not found");
                return;
            }

            String name = rs.getString("name");
            double price = rs.getDouble("price");
            String imagePath = rs.getString("image_path");
            rs.close();
            ps.close();

            // Check if item already in cart table
            String checkSql = "SELECT quantity FROM cart WHERE user_id = ? AND food_id = ?";
            ps = conn.prepareStatement(checkSql);
            ps.setInt(1, user.getId());
            ps.setInt(2, foodId);
            rs = ps.executeQuery();

            int newQty = 1;
            if(rs.next()) {
                int currentQty = rs.getInt("quantity");
                newQty = currentQty + 1;
                rs.close();
                ps.close();

                // Update quantity
                String updateSql = "UPDATE cart SET quantity = ? WHERE user_id = ? AND food_id = ?";
                ps = conn.prepareStatement(updateSql);
                ps.setInt(1, newQty);
                ps.setInt(2, user.getId());
                ps.setInt(3, foodId);
                ps.executeUpdate();
            } else {
                rs.close();
                ps.close();

                // Insert new row
                String insertSql = "INSERT INTO cart (user_id, food_id, quantity) VALUES (?, ?, ?)";
                ps = conn.prepareStatement(insertSql);
                ps.setInt(1, user.getId());
                ps.setInt(2, foodId);
                ps.setInt(3, newQty);
                ps.executeUpdate();
            }

            // Update session cartItems and quantityMap
            List<CartItem> cartItems = (List<CartItem>) session.getAttribute("cartItems");
            if(cartItems == null) cartItems = new ArrayList<>();

            CartItem existingItem = null;
            for(CartItem ci : cartItems) {
                if(ci.getFoodId() == foodId) {
                    existingItem = ci;
                    break;
                }
            }

            if(existingItem != null) {
                existingItem.setQuantity(newQty);
            } else {
                CartItem newItem = new CartItem();
                newItem.setFoodId(foodId);
                newItem.setName(name);
                newItem.setPrice(price);
                newItem.setImagePath(imagePath);
                newItem.setQuantity(newQty);
                cartItems.add(newItem);
            }
            session.setAttribute("cartItems", cartItems);

            Map<Integer, Integer> quantityMap = (Map<Integer, Integer>) session.getAttribute("quantityMap");
            if(quantityMap == null) quantityMap = new HashMap<>();
            quantityMap.put(foodId, newQty);
            session.setAttribute("quantityMap", quantityMap);

            response.sendRedirect("cart.jsp?msg=Item added to cart");

        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("menu.jsp?msg=Error adding item to cart");
        } finally {
            try { if(rs != null) rs.close(); } catch(Exception ignored) {}
            try { if(ps != null) ps.close(); } catch(Exception ignored) {}
            try { if(conn != null) conn.close(); } catch(Exception ignored) {}
        }
    }
}
