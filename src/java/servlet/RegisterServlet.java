package servlet;

import dao.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get user input
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Database variables
        Connection con = null;
        PreparedStatement checkStmt = null;
        PreparedStatement insertStmt = null;
        ResultSet rs = null;

        try {
            // Get DB connection
            con = DBConnection.getConnection();

            // Check if connection is successful
            if (con == null) {
                response.getWriter().println("Error: Database connection is null.");
                return;
            }

            // Check if email already exists
            String checkQuery = "SELECT 1 FROM users WHERE email = ?";
            checkStmt = con.prepareStatement(checkQuery);
            checkStmt.setString(1, email);
            rs = checkStmt.executeQuery();

            if (rs.next()) {
                // Email already exists
                response.sendRedirect("register.jsp?error=Email already registered");
            } else {
                // Insert new user
                String insertQuery = "INSERT INTO users(name, email, password) VALUES (?, ?, ?)";
                insertStmt = con.prepareStatement(insertQuery);
                insertStmt.setString(1, name);
                insertStmt.setString(2, email);
                insertStmt.setString(3, password); // Password should be hashed in real apps

                int rowsInserted = insertStmt.executeUpdate();

                if (rowsInserted > 0) {
                    response.sendRedirect("home.jsp?msg=Registered successfully, please login.");

                } else {
                    response.sendRedirect("register.jsp?error=Registration failed");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error occurred: " + e.getMessage());
        } finally {
            // Close all resources
            try {
                if (rs != null) rs.close();
                if (checkStmt != null) checkStmt.close();
                if (insertStmt != null) insertStmt.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
} 