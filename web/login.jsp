<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Login - QuickBite</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <form action="LoginServlet" method="post" class="login-form">
        <h2>Login to QuickBite</h2>
        
        <!-- 🔽 Show login error set from servlet -->
        <%
            String loginError = (String) request.getAttribute("loginError");
            if (loginError != null) {
        %>
            <p style="color: red;"><%= loginError %></p>
        <%
            }
        %>

        <!-- 🔽 Show message if coming from profile.jsp redirect -->
        <%
            String msg = request.getParameter("msg");
            if (msg != null && !msg.trim().isEmpty()) {
        %>
            <p style="color: red; font-weight: bold;"><%= msg %></p>
        <%
            }
        %>

        <!-- 🔽 Optional: Success message (like after logout or registration) -->
        <%
            String message = request.getParameter("message");
            if (message != null) {
        %>
            <p style="color: green;"><%= message %></p>
        <%
            }
        %>

        <label>Email:</label><br>
        <input type="email" name="email" required><br><br>

        <label>Password:</label><br>
        <input type="password" name="password" required><br><br>

        <input type="submit" value="Login">

        <p>New to QuickBite? <a href="register.jsp">Register here</a></p>
    </form>
</body>
</html>
