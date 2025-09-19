<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Register</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<header>
    <div class="header-left">
        <h2>QuickBite</h2>
    </div>
</header>    

 
 <div class="register-section">
    <form class="register-form" action="RegisterServlet" method="post">
        <h2>Register</h2>

        <!-- Messages -->
        <%
            String msg = request.getParameter("msg");
            String error = request.getParameter("error");
            if (msg != null) {
        %>
            <p style="color: green; text-align:center;"><%= msg %></p>
        <%
            } else if (error != null) {
        %>
            <p style="color: red; text-align:center;"><%= error %></p>
        <%
            }
        %>

        <label for="name">Name:</label>
        <input type="text" id="name" name="name" required>

        <label for="email">Email:</label>
        <input type="email" id="email" name="email" required>

        <label for="password">Password:</label>
        <input type="password" id="password" name="password" required>

        <input type="submit" value="Register">
    </form>
 </div>

</body>
</html>
