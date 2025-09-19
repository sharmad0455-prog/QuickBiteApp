<%@ page session="false" %> 
<!-- This page does not need a session because it is only static content -->

<html>
<head>
    <title>About Us - QuickBite</title>
    <!-- External CSS -->
    <link rel="stylesheet" href="css/style.css">

    <!-- Internal CSS styling -->
    <style>
        .content {
            max-width: 800px;
            margin: auto;
            padding: 30px;
            font-size: 18px;
            line-height: 1.6;
        }
        .contact-box {
            background-color: #f9f9f9;
            padding: 20px;
            border: 1px solid #ccc;
        }
        body {
            margin: 0;
            padding: 0;
            background: url('images/bkgd.jpg') no-repeat center center fixed;
            background-size: cover;
            font-family: Arial, sans-serif;
        }
    </style>
</head>
<body>

    <!-- ================= HEADER ================= -->
    <header>
        <div class="header-left">
            <h2>QuickBite</h2>
        </div>
    </header> 

    <!-- ================= ABOUT CONTENT ================= -->
    <div class="content">
        <h2>About QuickBite</h2>
        <div class="contact-box">
            <p>
                QuickBite is your go-to platform for quick and delicious meals 
                delivered right to your door. 
                We partner with local restaurants to bring a variety of food options directly to you.
            </p>
            <p>
                Whether you're craving pizza, burgers, maggi, or desserts ? QuickBite has it all!
            </p>
        </div>
    </div>

</body>
</html>
