<%@ page session="true" %>
<%
    String orderMsg = (String) session.getAttribute("orderMsg");
    if(orderMsg == null) {
        response.sendRedirect("menu.jsp");
        return;
    }
    session.removeAttribute("orderMsg"); // one time message
%>
<html>
<head>
    <title>Order Success</title>
    <link rel="stylesheet" href="css/style.css">
    <script>
        let seconds = 5;
        function countdown() {
            if(seconds > 0) {
                document.getElementById('countdown').innerText = seconds;
                seconds--;
                setTimeout(countdown, 1000);
            } else {
                window.location.href = 'menu.jsp';
            }
        }
        window.onload = countdown;
    </script>
</head>
<body>
    <header>
    <div class="header-left">
        <h2>QuickBite</h2>
    </div>
</header> 
    <h2><%= orderMsg %></h2>
    <p>You will be redirected to the menu page in <span id="countdown">5</span> seconds...</p>
</body>
</html>
