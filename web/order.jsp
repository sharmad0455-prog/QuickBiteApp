<%@ page import="model.FoodItem, dao.FoodDAO" %>
<%@ page import="java.sql.*" %>
<%
    String foodIdStr = request.getParameter("foodId");
    if(foodIdStr == null) {
        response.sendRedirect("menu.jsp?msg=Please select a food item first");
        return;
    }
    int foodId = Integer.parseInt(foodIdStr);
    FoodItem food = null;

    Connection conn = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/quickbite_db", "root", "123456");
        FoodDAO foodDAO = new FoodDAO(conn);
        food = foodDAO.getFoodById(foodId);
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if(conn != null) conn.close();
    }

    if(food == null) {
        response.sendRedirect("menu.jsp?msg=Food item not found");
        return;
    }
%>

<html>
<head>
    <title>Place Order</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header>
    <div class="header-left">
        <h2>QuickBite</h2>
    </div>
</header>  
    
    <div class="order-content-container">
    <h2>Order: <%= food.getName() %> (&#8377;<%= food.getPrice() %>)</h2>
    <form action="PlaceOrderServlet" method="post">
        <input type="hidden" name="foodId" value="<%= food.getId() %>">

        <label>Delivery Address:</label><br>
        <textarea name="address" required rows="4" cols="40"></textarea><br><br>

        <label>Payment Mode:</label><br>
        <select name="paymentMode" required>
            <option value="">--Select--</option>
            <option value="COD">Cash on Delivery</option>
            <option value="GPAY">Google Pay (GPAY)</option>
        </select><br><br>

        <button type="submit">Place Order</button>
    </form>
  </div>
       
</body>
</html>

