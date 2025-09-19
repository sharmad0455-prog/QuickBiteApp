package servlet;

import dao.DBConnection;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/RemoveFromFavouriteServlet")
public class RemoveFromFavouriteServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("home.jsp?msg=Please login first");
            return;
        }

        String itemIdStr = request.getParameter("itemId");

        if (itemIdStr != null) {
            try {
                int itemId = Integer.parseInt(itemIdStr);

                Connection conn = DBConnection.getConnection();
                String sql = "DELETE FROM favourites WHERE user_id = ? AND food_id = ?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setInt(1, user.getId());
                ps.setInt(2, itemId);

                int rows = ps.executeUpdate();
                if (rows > 0) {
                    System.out.println("Item removed from favourites");
                }

                ps.close();
                conn.close();

                // redirect back to favourites.jsp
                response.sendRedirect("favourites.jsp");

            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("error.jsp");
            }
        } else {
            response.sendRedirect("favourites.jsp");
        }
    }
}
