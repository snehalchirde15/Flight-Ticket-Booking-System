<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>AirLine Booking | Home</title>

<style>

body, html {
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

/* ===== HEADER ===== */
header {
    background-color: #0a3d62;
    color: white;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 15px 50px;
    position: sticky;
    top: 0;
    z-index: 1000;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
}

header h1 {
    font-size: 24px;
    margin: 0;
}

header nav a {
    color: white;
    text-decoration: none;
    margin-left: 25px;
    font-weight: bold;
    transition: color 0.3s;
}

header nav a:hover {
    color: #f1c40f;
}

/* ===== HERO SECTION ===== */
.hero {
    height: 85vh;
    background: linear-gradient(rgba(10, 61, 98, 0.6), rgba(10, 61, 98, 0.6)),
                url("https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1950&q=80");
    background-size: cover;
    background-position: center;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
    color: white;
    position: relative;
}

.hero-content h1 {
    font-size: 50px;
    margin-bottom: 15px;
    text-shadow: 2px 2px 10px rgba(0,0,0,0.6);
}

.hero-content p {
    font-size: 20px;
    margin-bottom: 30px;
    text-shadow: 1px 1px 8px rgba(0,0,0,0.5);
}

.hero-content a {
    padding: 14px 30px;
    background-color: #f1c40f;
    color: #0a3d62;
    font-size: 18px;
    text-decoration: none;
    border-radius: 8px;
    font-weight: bold;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    transition: background-color 0.3s, transform 0.3s;
}

.hero-content a:hover {
    background-color: #d4ac0d;
    transform: translateY(-3px);
}

/* ===== FEATURES ===== */
.features {
    padding: 60px 40px;
    background-color: #f4f6f7;
    text-align: center;
}

.features h2 {
    font-size: 36px;
    margin-bottom: 40px;
    color: #0a3d62;
}

.feature-box {
    display: flex;
    justify-content: space-around;
    flex-wrap: wrap;
}

.feature {
    width: 280px;
    background: white;
    padding: 25px;
    margin: 15px;
    border-radius: 10px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    transition: transform 0.3s;
}

.feature:hover {
    transform: translateY(-5px);
}

.feature h3 {
    color: #0a3d62;
    margin-bottom: 10px;
}

.feature p {
    font-size: 15px;
    color: #555;
}

/* ===== FOOTER ===== */
.footer {
    background-color: #0a3d62;
    color: white;
    text-align: center;
    padding: 15px;
    margin-top: 30px;
}
</style>
</head>

<body>

<!-- ✅ HEADER -->
<header>
    <h1> ✈ AirLine Booking</h1>
    <nav>
        <a href="<%= request.getContextPath() %>/components/home.jsp">Home</a>
        <a href="<%= request.getContextPath() %>/components/login.jsp">Login</a>
        <a href="<%= request.getContextPath() %>/components/contact.jsp">Contact Us</a>
        <a href="<%= request.getContextPath() %>/components/about.jsp">About Us</a>
    </nav>
</header>


<section class="hero">
    <div class="hero-content">
        <h1>Book Flights Easily & Securely</h1>
        <p>Fast booking • Best prices • Safe travel</p>
        <a href="<%= request.getContextPath() %>/components/login.jsp">Book Now</a>
    </div>
</section>

<!-- ===== FEATURES SECTION ===== -->
<section class="features">
    <h2>Why Choose Us?</h2>

    <div class="feature-box">
        <div class="feature">
            <h3>✈ Easy Booking</h3>
            <p>Book your flight in just a few simple steps with our user-friendly system.</p>
        </div>

        <div class="feature">
            <h3>💰 Best Prices</h3>
            <p>We offer competitive prices and exclusive deals on airline tickets.</p>
        </div>

        <div class="feature">
            <h3>🔒 Secure Payment</h3>
            <p>Your payment and personal information are fully secure with us.</p>
        </div>
    </div>
</section>


<div class="footer">
    © 2025 AirLine Booking | All Rights Reserved
</div>

</body>
</html>
