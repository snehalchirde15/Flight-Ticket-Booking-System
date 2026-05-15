<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="header.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #f4f6f9;
    }

    .outer {
        display: flex;
        justify-content: center;
        align-items: center;
        height: 90vh;
    }

    .contact-box {
        background: white;
        padding: 30px;
        width: 400px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #2c3e50;
    }

    input, textarea {
        width: 100%;
        padding: 10px;
        margin: 10px 0;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 14px;
    }

    textarea {
        resize: none;
        height: 100px;
    }

    button {
        width: 100%;
        padding: 10px;
        background: #2c3e50;
        color: white;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 16px;
    }

    button:hover {
        background: #34495e;
    }

    .info {
        margin-top: 20px;
        text-align: center;
        font-size: 14px;
        color: #555;
    }
</style>

</head>

<body>

<div class="outer">

    <div class="contact-box">
        <h2>Contact Us</h2>

        <form action="contact" method="post">
            <input type="text" name="name" placeholder="Enter your name" required />
            <input type="email" name="email" placeholder="Enter your email" required />
            <input type="text" name="subject" placeholder="Subject" required />
            <textarea name="message" placeholder="Your message..." required></textarea>

            <button type="submit">Send Message</button>
        </form>

        <div class="info">
            <p>📧 Email: support@ticket.com</p>
            <p>📞 Phone: +91 9876543210</p>
        </div>
    </div>

</div>

</body>
</html>