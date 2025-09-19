package servlet;

import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/CartOrderOneServlet")
public class CartOrderOneServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("home.jsp?msg=Please login first to place an order");
            return;
        }

        String foodIdStr = request.getParameter("foodId");
        String address = request.getParameter("address");
        String paymentMode = request.getParameter("paymentMode");

        if (foodIdStr == null || foodIdStr.trim().isEmpty() ||
            address == null || address.trim().isEmpty() ||
            paymentMode == null || paymentMode.trim().isEmpty()) {
            response.sendRedirect("paymentOne.jsp?foodId=" + foodIdStr + "&msg=Please fill all fields");
            return;
        }

        int foodId;
        try {
            foodId = Integer.parseInt(foodIdStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("paymentOne.jsp?msg=Invalid food ID");
            return;
        }

        int userId = user.getId();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("paymentOne.jsp?foodId=" + foodId + "&msg=Driver error");
            return;
        }

        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/quickbite_db", "root", "123456")) {

            // Get price of single food item
            double price = 0;
            String priceSql = "SELECT price FROM food_items WHERE id = ?";
            try (PreparedStatement psPrice = conn.prepareStatement(priceSql)) {
                psPrice.setInt(1, foodId);
                try (ResultSet rs = psPrice.executeQuery()) {
                    if (rs.next()) {
                        price = rs.getDouble("price");
                    } else {
                        response.sendRedirect("paymentOne.jsp?foodId=" + foodId + "&msg=Food item not found");
                        return;
                    }
                }
            }

            // Insert order
            String insertOrderSql = "INSERT INTO orders (user_id, total_amount, address, payment_mode) VALUES (?, ?, ?, ?)";
            int orderId;
            try (PreparedStatement psOrder = conn.prepareStatement(insertOrderSql, Statement.RETURN_GENERATED_KEYS)) {
                psOrder.setInt(1, userId);
                psOrder.setDouble(2, price);
                psOrder.setString(3, address);
                psOrder.setString(4, paymentMode);

                int affectedRows = psOrder.executeUpdate();
                if (affectedRows == 0) {
                    response.sendRedirect("paymentOne.jsp?foodId=" + foodId + "&msg=Failed to place order");
                    return;
                }

                try (ResultSet generatedKeys = psOrder.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        orderId = generatedKeys.getInt(1);
                    } else {
                        response.sendRedirect("paymentOne.jsp?foodId=" + foodId + "&msg=Failed to place order");
                        return;
                    }
                }
            }

            // Insert order item with quantity 1
            String insertOrderItemSql = "INSERT INTO order_items (order_id, food_id, quantity, price) VALUES (?, ?, ?, ?)";
            try (PreparedStatement psOrderItem = conn.prepareStatement(insertOrderItemSql)) {
                psOrderItem.setInt(1, orderId);
                psOrderItem.setInt(2, foodId);
                psOrderItem.setInt(3, 1);
                psOrderItem.setDouble(4, price);

                int rows = psOrderItem.executeUpdate();
                if (rows > 0) {
                    session.setAttribute("orderMsg", "Your order has been placed successfully!");
                    response.sendRedirect("order-success-cart.jsp");
                } else {
                    response.sendRedirect("paymentOne.jsp?foodId=" + foodId + "&msg=Failed to place order");
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("paymentOne.jsp?foodId=" + foodId + "&msg=Error occurred while placing order");
        }
    }
}
