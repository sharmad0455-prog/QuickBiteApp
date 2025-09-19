<%@ page import="model.FoodItem, dao.FoodDAO" %>
<%@ page import="java.sql.*" %>

<%
    // Get foodId parameter from request (from menu.jsp when user selects a food item)
    String foodIdStr = request.getParameter("foodId");

    // If no food item is selected, redirect back to menu page with a message
    if(foodIdStr == null || foodIdStr.trim().isEmpty()) {
        response.sendRedirect("menu.jsp?msg=Please select a food item first");
        return; // stop further execution
    }

    // Convert foodId from String to int
    int foodId = Integer.parseInt(foodIdStr);
    FoodItem food = null; // to hold selected food item details

    Connection conn = null;
    try {
        // Load MySQL JDBC driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Create database connection (DB name = quickbite_db, username = root, password = 123456)
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/quickbite_db", "root", "123456");

        // Create FoodDAO object and fetch food details by ID
        FoodDAO foodDAO = new FoodDAO(conn);
        food = foodDAO.getFoodById(foodId);

    } catch (Exception e) {
        // Print error (if any)
        e.printStackTrace();
    } finally {
        // Always close the connection to avoid memory leak
        if(conn != null) conn.close();
    }

    // If no food item found in DB, redirect back to menu
    if(food == null) {
        response.sendRedirect("menu.jsp?msg=Food item not found");
        return;
    }
%>

<html>
<head>
    <title>Proceed Payment - <%= food.getName() %></title>
    <link rel="stylesheet" href="css/style.css">
    <script>
        // JavaScript function for countdown timer
        function startCountdown(seconds) {
            let counter = seconds;
            const countdownElem = document.getElementById('countdown');
            const interval = setInterval(() => {
                if(counter <= 0) {
                    clearInterval(interval);
                    window.location.href = 'menu.jsp'; // redirect after countdown
                } else {
                    countdownElem.textContent = counter;
                    counter--; // decrease counter every second
                }
            }, 1000);
        }
    </script>
</head>
<body>
<header>
    <div class="header-left">
        <h2>QuickBite</h2> <!-- Website/App name -->
    </div>
</header>

<div class="order-content-container">
    <!-- Display selected food item details -->
    <h2>Order: <%= food.getName() %> (&#8377;<%= food.getPrice() %>)</h2>

    <!-- Payment Form -->
    <form action="PlaceOrderServlet" method="post" id="paymentForm">
        <!-- Hidden input to send selected foodId -->
        <input type="hidden" name="foodId" value="<%= food.getId() %>">

        <!-- Delivery Address input -->
        <label>Delivery Address:</label><br>
        <textarea name="address" required rows="4" cols="40" placeholder="Enter your delivery address"></textarea><br><br>

        <!-- Payment mode dropdown -->
        <label>Payment Mode:</label><br>
        <select name="paymentMode" required>
            <option value="">--Select--</option>
            <option value="COD">Cash on Delivery</option>
            <option value="GPAY">Google Pay (GPAY)</option>
        </select><br><br>

        <!-- Submit button -->
        <button type="submit">Proceed Payment</button>
    </form>

    <%-- If order was successful, show success message and start countdown --%>
    <%
        String orderMsg = (String) session.getAttribute("orderMsg");
        if(orderMsg != null) {
            session.removeAttribute("orderMsg"); // clear after showing once
    %>
        <div style="margin-top:20px; color: green; font-weight: bold;">
            <p><%= orderMsg %></p>
            <p>Redirecting to menu in <span id="countdown">5</span> seconds...</p>
            <script>startCountdown(5);</script>
        </div>
    <% } %>
</div>
</body>
</html>
