package servlet;

import model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("home.jsp?msg=Please login first");
            return;
        }

        String foodIdStr = request.getParameter("foodId");
        String address = request.getParameter("address");
        String paymentMode = request.getParameter("paymentMode");

        if(foodIdStr == null || foodIdStr.trim().isEmpty() ||
           address == null || address.trim().isEmpty() ||
           paymentMode == null || paymentMode.trim().isEmpty()) {
            response.sendRedirect("paymentone.jsp?foodId=" + foodIdStr + "&msg=Please fill all fields");
            return;
        }

        int foodId = Integer.parseInt(foodIdStr);
        int userId = user.getId();

        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/quickbite_db", "root", "123456")) {
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Assume you insert the order into the database here...

            // For example:
            String insertOrderSql = "INSERT INTO orders (user_id, total_amount, address, payment_mode) VALUES (?, ?, ?, ?)";
            double price = 0;

            // Fetch price of food item
            try (PreparedStatement psPrice = conn.prepareStatement("SELECT price FROM food_items WHERE id = ?")) {
                psPrice.setInt(1, foodId);
                try (ResultSet rs = psPrice.executeQuery()) {
                    if(rs.next()) {
                        price = rs.getDouble("price");
                    } else {
                        response.sendRedirect("paymentone.jsp?foodId=" + foodId + "&msg=Food item not found");
                        return;
                    }
                }
            }

            int orderId;
            try (PreparedStatement psOrder = conn.prepareStatement(insertOrderSql, Statement.RETURN_GENERATED_KEYS)) {
                psOrder.setInt(1, userId);
                psOrder.setDouble(2, price);
                psOrder.setString(3, address);
                psOrder.setString(4, paymentMode);

                int affectedRows = psOrder.executeUpdate();
                if(affectedRows == 0) {
                    response.sendRedirect("paymentone.jsp?foodId=" + foodId + "&msg=Failed to place order");
                    return;
                }

                try (ResultSet generatedKeys = psOrder.getGeneratedKeys()) {
                    if(generatedKeys.next()) {
                        orderId = generatedKeys.getInt(1);
                    } else {
                        response.sendRedirect("paymentone.jsp?foodId=" + foodId + "&msg=Failed to place order");
                        return;
                    }
                }
            }

            // Insert order item
            String insertOrderItemSql = "INSERT INTO order_items (order_id, food_id, quantity, price) VALUES (?, ?, ?, ?)";
            try (PreparedStatement psOrderItem = conn.prepareStatement(insertOrderItemSql)) {
                psOrderItem.setInt(1, orderId);
                psOrderItem.setInt(2, foodId);
                psOrderItem.setInt(3, 1);
                psOrderItem.setDouble(4, price);
                psOrderItem.executeUpdate();
            }

            // Set success message in session
            session.setAttribute("orderMsg", "Your order has been placed successfully!");

            // Redirect back to paymentone.jsp to show success message and countdown
            response.sendRedirect("paymentone.jsp?foodId=" + foodId);

        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("paymentone.jsp?foodId=" + foodId + "&msg=Error occurred while placing order");
        }
    }
}
