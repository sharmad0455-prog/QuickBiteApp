package servlet;

import dao.DBConnection;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try (Connection con = DBConnection.getConnection()) {

            // Check if connection is null
            if (con == null) {
                request.setAttribute("loginError", "Database connection failed");
                request.getRequestDispatcher("home.jsp").forward(request, response);
                return;
            }

            // SQL to check email & password
            String query = "SELECT * FROM users WHERE email = ? AND password = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // If user is found, store data in session
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String emailFromDB = rs.getString("email");

                User user = new User(id, name, emailFromDB);

                HttpSession session = request.getSession();
                session.setAttribute("user", user);

                // Redirect to menu/dashboard
                response.sendRedirect("menu.jsp");

            } else {
                // Invalid credentials → forward to home.jsp with error message
                request.setAttribute("loginError", "Invalid email or password");
                request.getRequestDispatcher("home.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("loginError", "Server error. Please try again.");
            request.getRequestDispatcher("home.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        response.sendRedirect("home.jsp");
    }
}
