<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>  
<%  
    // Get "orderMsg" attribute from session  
    String orderMsg = (String) session.getAttribute("orderMsg");  
    
    // If orderMsg is null, set a default success message  
    if(orderMsg == null) {  
        orderMsg = "Your order has been placed successfully!";  
    } else {  
        // If orderMsg exists, remove it from session after displaying  
        session.removeAttribute("orderMsg");  
    }  
%>  

<!DOCTYPE html>  
<html>  
<head>  
    <title>Order Success</title>  

    <!-- Automatically redirect to menu.jsp after 5 seconds -->  
    <meta http-equiv="refresh" content="5; URL=menu.jsp" />  

    <!-- Page Styling with CSS -->  
    <style>  
        body {  
            font-family: Arial, sans-serif; /* Font style */  
            background-color: #f8f9fa;      /* Light gray background */  
            text-align: center;             /* Center align all text */  
            padding: 50px;                  /* Add spacing around content */  
        }  
        .success-message {  
            font-size: 24px;    /* Large font size for success message */  
            color: #28a745;     /* Green color (success indication) */  
            margin-bottom: 20px;  
        }  
        .countdown {  
            font-size: 18px;  
            color: #555;        /* Dark gray color */  
        }  
    </style>  

    <!-- JavaScript Countdown Timer -->  
    <script>  
        let seconds = 5;  // Start countdown value  
        function countdown() {  
            if(seconds > 0) {  
                // Update countdown text inside span with id 'countdown'  
                document.getElementById('countdown').innerText = seconds;  
                seconds--;  
                // Call the function again after 1 second  
                setTimeout(countdown, 1000);  
            } else {  
                // When countdown finishes, redirect to menu.jsp  
                window.location.href = 'menu.jsp';  
            }  
        }  
        // Start countdown when the page loads  
        window.onload = countdown;  
    </script>  
</head>  
<body>  

    <!-- Display the success message -->  
    <div class="success-message"><%= orderMsg %></div>  

    <!-- Display countdown text -->  
    <div class="countdown">Redirecting to Menu page in <span id="countdown">5</span> seconds...</div>  

</body>  
</html>  
