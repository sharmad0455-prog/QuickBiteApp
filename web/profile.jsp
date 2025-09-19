<%@ page import="java.sql.*, model.User" %>   <%-- Import SQL classes and your User model class --%>
<%@ page session="true" %>   <%-- Enable session (needed to fetch logged-in user) --%>

<%
    // Get the User object stored in session
    User user = (User) session.getAttribute("user");

    // If user is not logged in, redirect to home.jsp with a message
    if(user == null) {
        response.sendRedirect("home.jsp?msg=Before checking profile, please login");
        return;  // stop executing rest of the page
    }

    // Get userId from the session user object
    int userId = user.getId();

    // Variables to hold profile info
    String name = "";
    String email = "";

    // JDBC objects
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        // Load MySQL JDBC driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Connect to database (DB name = quickbite_db, user=root, password=123456)
        conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/quickbite_db", "root", "123456");

        // SQL query to fetch name and email of logged-in user
        String sql = "SELECT name, email FROM users WHERE id = ?";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, userId);   // Set parameter = logged-in user's id
        rs = ps.executeQuery();

        // If record found, store name and email in variables
        if(rs.next()) {
            name = rs.getString("name");
            email = rs.getString("email");
        }
    } catch(Exception e) {
        e.printStackTrace();   // Print error if something goes wrong
    } finally {
        // Close ResultSet, PreparedStatement, and Connection safely
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(conn != null) conn.close();
    }
%>

<html>
<head>
    <title>Profile</title>
    <link rel="stylesheet" href="css/style.css"> <%-- External CSS --%>
</head>
<body>
    <header>
        <div class="header-left">
            <h2>QuickBite</h2>
        </div>
    </header>
    
    <div class="profile-box">
        <h2>Your Profile</h2>
        <p>Name: <%= name %></p>   <%-- Display fetched name --%>
        <p>Email: <%= email %></p> <%-- Display fetched email --%>
        <a href="logout.jsp">Logout</a> <%-- Logout link --%>
    </div>
    
</body>
</html>
