<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>QuickBite - Welcome</title>
    <!-- Linking external CSS file -->
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <!-- ================= HEADER ================= -->
    <header>
        <div class="header-left">
            <h2>QuickBite</h2> <!-- Website name/logo -->
        </div>
    </header> 

    <!-- ================= TAGLINE SECTION ================= -->
    <section class="tagline-section">
        <h1>🍔 QuickBite — Taste That Brings You Home 🍕</h1> <!-- Main heading -->
        <!-- Different taglines for attraction -->
        <p>“Where Every Bite Feels Like the First.”</p>
        <p>“Happiness Served Fresh, Just for You.”</p>
        <p>“One Click Away from Your Cravings.”</p>
        <!-- Link to login page -->
        <a href="home.jsp">Login to Order Now</a>
    </section>

    <!-- ================= ABOUT SECTION ================= -->
    <div class="info-section1">
        <!-- About us image -->
        <img src="images/aboutus.jpg" alt="About Us">
        <div class="info-text1">
            <h2>About QuickBite</h2>
            <p>QuickBite brings you fresh, flavorful meals prepared with love and care. 
            Our mission is to deliver happiness with every bite and make dining a delightful experience for everyone.</p>
            <p>Discover our journey, values, and passion for serving you the best food in town.</p>
            <!-- Link to About Us page -->
            <a href="about.jsp">About Us</a>
        </div>
    </div>

    <!-- ================= CONTACT SECTION ================= -->
    <div class="info-section1">
        <img src="images/contact.jpg" alt="Contact Us"> <!-- Contact image -->
        <div class="info-text1">
            <h2>Contact Us</h2>
            <p>Have a question, suggestion, or just want to say hi? We’re here to listen. 
            Our team is ready to assist you with orders, feedback, and more.</p>
            <p>Reach out to us through our contact page and we’ll get back to you as soon as possible.</p>
            <!-- Link to Contact Us page -->
            <a href="contact.jsp">Contact Us</a>
        </div>
    </div>

    <!-- ================= PRIVACY POLICY SECTION ================= -->
    <div class="info-section1">
        <img src="images/privacy.jpg" alt="Privacy Policy"> <!-- Privacy image -->
        <div class="info-text1">
            <h2>Privacy Policy</h2>
            <p>Your trust matters to us. That’s why we ensure your personal data is protected with the highest level of security.</p>
            <p>Learn more about how we handle and safeguard your information in our privacy policy.</p>
            <!-- Link to Privacy Policy page -->
            <a href="privacypolicy.jsp">Privacy Policy</a>
        </div>
    </div>
   
    <!-- ================= FOOTER ================= -->
    <hr>
    <footer>
        <p>&copy; 2025 <strong>QuickBite</strong>. All rights reserved.</p>
    </footer>

</body>
</html>
