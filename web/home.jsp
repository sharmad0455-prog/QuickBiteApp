<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>QuickBite - Home</title>
    <!-- Link to external CSS -->
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <!-- ================= HEADER ================= -->
    <!-- Instead of repeating header code, including header.jsp -->
    <jsp:include page="header.jsp"/>

    <!-- ================= LOGIN SECTION ================= -->
    <section class="login-section">
        <!-- Login form comes from login.jsp -->
        <jsp:include page="login.jsp" />
    </section>

    <!-- ================= FOOD GALLERY ================= -->
    <section class="food-gallery">
        <h2>Our Fast Food Picks</h2>
        <div class="gallery-scroll">
            <!-- Displaying sample food images -->
            <img src="images/Burger.jpeg" alt="Burger">
            <img src="images/pizza.jpg" alt="Pizza">
            <img src="images/pasta.jpeg" alt="Pasta">
            <img src="images/white-sauce-pasta.jpg" alt="White Sauce Pasta">
            <img src="images/salad.jpg" alt="Salad">
            <img src="images/chilli.jpeg" alt="Chilli">
        </div>
    </section>

    <!-- ================= WHY CHOOSE US SECTION ================= -->
    <section class="why-choose">
        <h2>Why Choose Us?</h2>
        <div class="features-scroll">
            
            <!-- Card 1 -->
            <div class="feature-card">
                <h3>Free Delivery</h3>
                <img src="images/fast-delivery.png" alt="Free Delivery">
                <p>Get your food delivered at no extra cost on all orders.</p>
            </div>

            <!-- Card 2 -->
            <div class="feature-card">
                <h3>Fresh Ingredients</h3>
                <img src="images/Fresh.png" alt="Fresh Ingredients">
                <p>We use only the freshest produce and high-quality meat.</p>
            </div>

            <!-- Card 3 -->
            <div class="feature-card">
                <h3>Offers</h3>
                <img src="images/offers.jpg" alt="Offers">
                <p>Delicious deals you can’t resist – grab them before they’re gone!</p>
            </div>
        </div>
    </section>

    <!-- ================= FOOTER ================= -->
    <hr>
    <footer>
        <p>&copy; 2025 <strong>QuickBite</strong>. All rights reserved.</p>
        <nav>
            <!-- Footer navigation links -->
            <a href="contact.jsp">Contact</a>
            <a href="about.jsp">About</a>
            <a href="privacypolicy.jsp">Privacy</a>
        </nav>
    </footer>    

</body>
</html>
