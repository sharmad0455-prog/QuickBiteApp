<%@ page import="java.sql.*, java.util.*, model.*, dao.*" %> 
<%@ page import="model.User" %>
<%@ page session="true" %>

<%
    // Get the logged-in user from session
    User user = (User) session.getAttribute("user");

    Connection conn = null;
    List<FoodItem> menu = null;

    try {
        // Load MySQL driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Connect to database "quickbite_db" (user: root, password: 123456)
        conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/quickbite_db", "root", "123456"
        );

        // Use DAO to fetch food items
        FoodDAO foodDAO = new FoodDAO(conn);
        menu = foodDAO.getAllFood();
    } catch (Exception e) {
        e.printStackTrace(); // Print error if database fails
    }
%>

<html>
<head>
    <title>Menu</title>
    <!-- External CSS file -->
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <!-- ================= HEADER ================= -->
<header>
    <div class="header-left">
        <h2>QuickBite</h2>
    </div> 
    <nav class="header-right">
        <!-- Navigation links -->
        <a href="home.jsp">Home</a>
        <a href="menu.jsp">Menu</a>
    </nav>
</header> 
   

    <!-- ================= SUB NAVIGATION ================= -->
    <div class="sub-nav">
        <div class="left-text">Enjoy your delicious fast food</div>
        <div class="right-links">
            <!-- Links to cart, favourites and profile -->
            <a href="cart.jsp">Cart</a>
            <a href="favourites.jsp">Favourites</a>
            <a href="profile.jsp">Profile</a>
        </div>
    </div>

    <!-- ================= WELCOME MESSAGE ================= -->
    <div style="text-align:left; color:#2980b9; margin-top:10px; margin-left:10px;font-weight:bold; font-size:18px;">
        <%
            if (user != null) {
                out.print("Welcome, " + user.getName() + "!");
            } else {
                out.print("Welcome, Customer!");
            }
        %>
    </div>

    <!-- ================= MENU ITEMS ================= -->
    <div class="menu-container">
        <%
            if (menu != null) {
                // Loop through all food items and display them
                for (FoodItem item : menu) {
                    String imgPath = item.getImagePath();
                    if (imgPath != null) {
                        imgPath = imgPath.trim().toLowerCase(); // Clean image path
                    }
        %>
        <div class="menu-card">
            <!-- Show food image -->
            <img src="<%= request.getContextPath() %>/images/<%= imgPath %>" 
                 alt="<%= item.getName() %>">

            <!-- Show food name -->
            <h3><%= item.getName() %></h3>

            <!-- Show food price -->
            <p>&#8377;<%= item.getPrice() %></p>

            <!-- BUY NOW FORM -->
            <form action="BuyNowServlet" method="post" style="margin-bottom: 10px;">
                <input type="hidden" name="foodId" value="<%= item.getId() %>">
                <button type="submit" class="buy-btn">Buy Now</button>
            </form>

            <!-- ADD TO CART FORM -->
            <form action="AddToCartServlet" method="post">
                <input type="hidden" name="foodId" value="<%= item.getId() %>">
                <button type="submit">Add to Cart</button>
            </form>

            <!-- ADD TO FAVOURITES FORM -->
            <form action="AddToFavouritesServlet" method="post">
                <input type="hidden" name="foodId" value="<%= item.getId() %>">
                <button type="submit" class="fav-btn">Add to Favourites</button>
            </form>
        </div>
        <%
                } // end for loop
            } // end if
        %>
    </div>

</body>
</html>
