<%@ page import="java.sql.*, java.util.*, model.FoodItem" %>
<%
    // Get current logged-in user from session
    model.User user = (model.User) session.getAttribute("user");
    if(user == null) {
        // If user is not logged in, redirect to login page (home.jsp)
        response.sendRedirect("home.jsp?msg=Please login first");
        return; // Stop further execution
    }

    // Get the userId from logged-in user object
    int userId = user.getId();

    // Database connection objects
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    // List to hold cart items
    List<FoodItem> cartItems = new ArrayList<>();
    // Map to hold itemId -> quantity mapping
    Map<Integer, Integer> quantityMap = new HashMap<>();
    // Total cart value
    double total = 0;

    try {
        // Load MySQL driver
        Class.forName("com.mysql.cj.jdbc.Driver");
        // Connect to quickbite_db
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/quickbite_db", "root", "123456");

        // Query to fetch cart items with food details
        String sql = "SELECT c.food_id, c.quantity, f.name, f.price, f.image_path " +
                     "FROM cart c JOIN food_items f ON c.food_id = f.id WHERE c.user_id = ?";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, userId); // Set logged-in userId
        rs = ps.executeQuery();

        // Process each record from result set
        while(rs.next()) {
            FoodItem item = new FoodItem();
            item.setId(rs.getInt("food_id"));
            item.setName(rs.getString("name"));
            item.setPrice(rs.getDouble("price"));
            item.setImagePath(rs.getString("image_path"));

            // Get quantity from cart
            int qty = rs.getInt("quantity");

            // Add item to cart list
            cartItems.add(item);
            // Store quantity in map
            quantityMap.put(item.getId(), qty);

            // Update total = total + (price * quantity)
            total += item.getPrice() * qty;
        }
    } catch(Exception e) {
        e.printStackTrace(); // Print error in server log
    } finally {
        // Close resources to avoid memory leak
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(conn != null) conn.close();
    }
%>

<html>
<head>
    <title>Your Cart</title>
    <link rel="stylesheet" href="css/style.css">
    <script>
        // Confirm before clearing the whole cart
        function confirmClearCart() {
            return confirm("Are you sure you want to clear the whole cart?");
        }

        // Confirm before removing a single item
        function confirmRemoveItem() {
            return confirm("Are you sure you want to remove this item?");
        }
    </script>
</head>
<body>
<header>
    <div class="header-left">
        <h2>QuickBite</h2>
    </div>
</header>    

<!-- Cart header section -->
<div class="cart-header">
    <h2 class="cart-title">Your Cart</h2>
    <div class="cart-actions">
        <!-- Link to continue shopping -->
        <a href="menu.jsp" class="cart-btn">Continue Shopping</a>
        <!-- Button to clear all items from cart -->
        <form action="ClearCartServlet" method="post" onsubmit="return confirmClearCart();">
            <button type="submit" class="cart-btn danger">Clear All</button>
        </form>
    </div>
</div>

<%
    // If cart is empty, show message
    if(cartItems.isEmpty()) {
%>
    <p class="empty-cart-msg">Your cart is empty. <a href="menu.jsp">Go to Menu</a></p>
<%
    } else {
%>
    <!-- If cart has items, show them -->
    <div class="cart-container">
    <%
        // Loop through cart items
        for(FoodItem item : cartItems) {
            int qty = quantityMap.get(item.getId()); // Get quantity
            double subtotal = item.getPrice() * qty; // Calculate subtotal
    %>
        <!-- Single cart item card -->
        <div class="cart-item-card">
            <!-- Food image -->
            <img src="images/<%=item.getImagePath()%>" alt="<%=item.getName()%>" class="cart-item-img">
            
            <!-- Item details -->
            <div class="cart-item-details">
                <h3><%=item.getName()%></h3>
                <p>Quantity: <%=qty%></p>
                <p>Price: &#8377;<%=item.getPrice()%></p>
                <p>Subtotal: &#8377;<%=subtotal%></p>
                
                <!-- Actions for each item -->
                <div class="cart-actions-row">
                    <!-- Buy single item -->
                    <form action="paymentone.jsp" method="post">
                        <input type="hidden" name="foodId" value="<%= item.getId() %>">
                        <button type="submit" class="buy-now-btn">Buy</button>
                    </form>

                    <!-- Remove single item -->
                    <form action="RemoveFromCartServlet" method="post" onsubmit="return confirmRemoveItem();">
                        <input type="hidden" name="foodId" value="<%= item.getId() %>">
                        <button type="submit" class="remove-btn">Remove</button>
                    </form>
                </div>
            </div>
        </div>
    <%
        }
    %>

    <!-- Show total amount -->
    <div class="cart-total">
        <strong>Total Amount: &#8377;<%=String.format("%.2f", total) %></strong>
    </div>
  
<%
    }
%>

</body>
</html>
