<%
    // Java code: Invalidate the session
    session.invalidate();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Logout</title>
    <meta charset="UTF-8">
    <!-- No need for meta refresh, JavaScript will handle redirect -->
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f0f0;
            text-align: center;
            margin-top: 100px;
        }
        .countdown {
            font-size: 24px;
            font-weight: bold;
            color: green;
        }
    </style>
    <script>
        let seconds = 5;
        function countdown() {
            const display = document.getElementById("timer");
            display.innerText = seconds;
            seconds--;
            if (seconds < 0) {
                window.location.href = "home1.jsp";
            } else {
                setTimeout(countdown, 1000);
            }
        }
        window.onload = countdown;
    </script>
</head>
<body>
    <h2>You have been logged out successfully.</h2>
    <p>You will be redirected to the home page in <span id="timer">5</span> seconds...</p>
</body>
</html>
