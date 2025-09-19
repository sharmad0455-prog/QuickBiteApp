package servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/ClearCartServlet")
public class ClearCartServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        model.User user = (model.User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("home.jsp?msg=Please login first");
            return;
        }

        int userId = user.getId();

        try (Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/quickbite_db", "root", "123456");
             PreparedStatement ps = conn.prepareStatement("DELETE FROM cart WHERE user_id = ?")) {

            Class.forName("com.mysql.cj.jdbc.Driver");
            ps.setInt(1, userId);
            ps.executeUpdate();

        } catch(Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("cart.jsp?msg=All items cleared from cart");
    }
}
