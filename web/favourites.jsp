<%@ page import="java.sql.*, model.*, dao.*" %>   <%-- Importing SQL classes, model package, and DAO package --%>
<%@ page import="java.util.*" %>   <%-- Importing utility classes like List, ArrayList --%>

<%@ page session="true" %>   <%-- Enable session support in this JSP page --%>
<%
    // Retrieve user object from session
    User user = (User) session.getAttribute("user");
    
    // If user is not logged in, redirect to home.jsp with message
    if(user == null) {
        response.sendRedirect("home.jsp?msg=Please login first");
        return; // Stop further execution
    }

    // Database connection variables
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    
    // List to store favourite food items of the user
    List<FoodItem> favItems = new ArrayList<>();

    try {
        // Load MySQL JDBC driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Establish connection to database (quickbite_db)
        conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/quickbite_db", "root", "123456");

        // SQL query to fetch favourite items of logged-in user
        String sql = "SELECT f.id, f.name, f.price, f.image_path " +
                     "FROM food_items f " +
                     "JOIN favourites fav ON f.id = fav.food_id " +
                     "WHERE fav.user_id = ?";
        
        ps = conn.prepareStatement(sql);
        ps.setInt(1, user.getId());   // Set userId in query
        rs = ps.executeQuery();

        // Loop through result set and store in favItems list
        while(rs.next()) {
            FoodItem item = new FoodItem();
            item.setId(rs.getInt("id"));
            item.setName(rs.getString("name"));
            item.setPrice(rs.getDouble("price"));
            item.setImagePath(rs.getString("image_path"));
            favItems.add(item);
        }

    } catch(Exception e) {
        e.printStackTrace();   // Print any exception (debugging)
    } finally {
        // Close resultset, statement and connection safely
        try { if(rs != null) rs.close(); } catch(Exception ignored) {}
        try { if(ps != null) ps.close(); } catch(Exception ignored) {}
        try { if(conn != null) conn.close(); } catch(Exception ignored) {}
    }
%>

<html>
<head>
    <title>Your Favourites</title>
    <link rel="stylesheet" href="css/style.css"> <%-- Linking external stylesheet --%>
</head>
<body>
    <!-- Header section -->
    <header>
        <div class="header-left">
            <h2>QuickBite</h2>
        </div>
        <nav class="header-right">
            <a href="home.jsp">Home</a>
            <a href="menu.jsp">Menu</a>
        </nav>
    </header> 

    <!-- Favourites page header with buttons -->
    <div class="favt-header">
        <h2 class="favt-title">Your Favourite Items</h2>
        <div class="favt-actions">
            <!-- Button to continue shopping -->
            <a href="menu.jsp" class="favt-btn">Continue Shopping</a>
            
            <!-- Button to clear all favourites -->
            <form action="ClearCartServlet" method="post"  
                  onsubmit="return confirmClearCart();">
                <button type="submit" class="favt-btn danger">Clear All</button>
            </form>
        </div>
    </div>

    <!-- Favourite items list -->
    <div class="favt-container">
    <% if(favItems.isEmpty()) { %>
        <!-- Show this if no favourite items -->
        <p>No favourites added yet.</p>
    <% } else { %>
        <ul style="list-style:none; padding:0;">
            <% for(FoodItem item : favItems) { %>
                <li style="margin-bottom: 20px;">
                    <!-- Show food image -->
                    <img src="images/<%= item.getImagePath() %>" 
                         alt="<%= item.getName() %>" 
                         width="150" height="150" 
                         style="vertical-align: middle; margin-right: 10px;"/>
                    
                    <!-- Show food name and price -->
                    <strong><%= item.getName() %></strong> - &#8377;<%= item.getPrice()%>
                    
                    <!-- Action buttons for each item -->
                    <div class="favt-actions-row">
                        <!-- Buy Now button (redirect to payment page) -->
                        <form action="paymentone.jsp" method="post" style="display:inline;">
                            <input type="hidden" name="itemId" value="<%= item.getId() %>"/>
                            <button type="submit" class="buy-now-btn">Buy</button>
                        </form>

                        <!-- Remove from favourites button -->
                        <form action="RemoveFromFavouriteServlet" method="post" style="display:inline;" 
                              onsubmit="return confirm('Remove this item?');">
                            <input type="hidden" name="itemId" value="<%= item.getId() %>"/>
                            <button type="submit" class="remove-btn">Remove</button>
                        </form>
                    </div>
                </li>
            <% } %>
        </ul>
    <% } %>
    </div>
</body>
</html>
