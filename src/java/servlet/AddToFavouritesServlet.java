package servlet;

import model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/AddToFavouritesServlet")
public class AddToFavouritesServlet extends HttpServlet {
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

        int foodId = Integer.parseInt(foodIdStr);

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/quickbite_db", "root", "123456");

            // Check if already in favourites
            String checkSql = "SELECT id FROM favourites WHERE user_id = ? AND food_id = ?";
            ps = conn.prepareStatement(checkSql);
            ps.setInt(1, user.getId());
            ps.setInt(2, foodId);
            rs = ps.executeQuery();

            if(!rs.next()) {
                rs.close();
                ps.close();

                // Insert new favourite
                String insertSql = "INSERT INTO favourites (user_id, food_id) VALUES (?, ?)";
                ps = conn.prepareStatement(insertSql);
                ps.setInt(1, user.getId());
                ps.setInt(2, foodId);
                ps.executeUpdate();

                response.sendRedirect("favourites.jsp?msg=Added to favourites");
            } else {
                response.sendRedirect("favourites.jsp?msg=Already in favourites");
            }

        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("menu.jsp?msg=Error adding to favourites");
        } finally {
            try { if(rs != null) rs.close(); } catch(Exception ignored) {}
            try { if(ps != null) ps.close(); } catch(Exception ignored) {}
            try { if(conn != null) conn.close(); } catch(Exception ignored) {}
        }
    }
}
