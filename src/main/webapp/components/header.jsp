<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Header</title>

<head>
  <style>
.header {
    width: 100%;
    height: 70px;
    background-color: #0a3d62;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 30px;
    box-sizing: border-box;
}

.logo {
    font-size: 28px;
    font-weight: bold;
    color: #f1c40f;
}

.nav a {
    margin-left: 20px;
    text-decoration: none;
    color: white;
    font-size: 18px;
    font-weight: 500;
}

.nav a:hover {
    color: #f1c40f;
}
</style>

<div class="header">
    <div class="logo">✈ AirLine Booking</div>

    <div class="nav">
        <a href="<%= request.getContextPath() %>/index.jsp">Home</a>
        <a href="<%= request.getContextPath() %>/components/login.jsp">Login</a>
        <a href="<%= request.getContextPath() %>/components/contact.jsp">Contact Us</a>
        <a href="<%=request.getContextPath() %>/components/about.jsp">About</a>
    </div>
</div>   