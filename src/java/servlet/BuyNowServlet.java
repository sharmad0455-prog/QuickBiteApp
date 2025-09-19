package servlet;

import model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/BuyNowServlet")
public class BuyNowServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            // Login nahi hai, home.jsp pe bhejo with msg
            response.sendRedirect("home.jsp?msg=Please login first to place an order");
            return;
        }

        // Login hai, order page bhejo with foodId
        String foodId = request.getParameter("foodId");
        response.sendRedirect("order.jsp?foodId=" + foodId);
        
        
    }
}
