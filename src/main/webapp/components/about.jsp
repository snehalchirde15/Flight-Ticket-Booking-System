<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About - Ticket Booking System</title>
<%@ include file="header.jsp" %>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #0a3d62;
    }

    /* Navbar */
    .navbar {
        background-color: #2c3e50;
        padding: 15px;
        color: white;
        text-align: center;
        font-size: 22px;
        font-weight: bold;
    }

    /* Container */
    .container {
        width: 80%;
        margin: 40px auto;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    h1 {
        color: #2c3e50;
        text-align: center;
    }

    p {
        font-size: 16px;
        line-height: 1.7;
        color: #555;
    }

    /* Features */
    .features {
        margin-top: 30px;
    }

    .feature-box {
        display: flex;
        justify-content: space-between;
        margin-top: 20px;
    }

    .card {
        width: 30%;
        background: #ecf0f1;
        padding: 20px;
        border-radius: 8px;
        text-align: center;
        transition: 0.3s;
    }

    .card:hover {
        background: #3498db;
        color: white;
        transform: scale(1.05);
    }

    /* Footer */
    .footer {
        margin-top: 40px;
        text-align: center;
        color: #777;
    }
</style>

</head>

<body>



<div class="container">

    <h1>About Our System</h1>

    <p>
        Our Ticket Booking System is a web-based application designed to make booking tickets easy, fast, and secure.
        Users can browse available events, select seats, and book tickets instantly without standing in queues.
    </p>

    <p>
        This system is built using modern technologies like Java, JSP, MySQL, HTML, CSS, and JavaScript to ensure
        smooth performance and user-friendly experience.
    </p>

    <!-- Features Section -->
    <div class="features">
        <h2>Key Features</h2>

        <div class="feature-box">

            <div class="card">
                <h3>🎫 Easy Booking</h3>
                <p>Book tickets quickly with a simple and clean interface.</p>
            </div>

            <div class="card">
                <h3>💳 Secure Payment</h3>
                <p>Safe and reliable payment system for transactions.</p>
            </div>

            <div class="card">
                <h3>📊 Real-time Updates</h3>
                <p>Get instant updates on ticket availability.</p>
            </div>

        </div>
    </div>

    <!-- Footer -->
    <div class="footer">
        <p>© 2026 Ticket Booking System | Developed by Snehal</p>
    </div>

</div>

</body>
</html>