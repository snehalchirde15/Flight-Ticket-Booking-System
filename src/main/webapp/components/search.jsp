<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Flight" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Flights</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 0;
        background: #f0f4f8; 
    color: #333;
    }

    h2 {
        text-align: center;
        color: #003366;
        margin-top: 40px;
        font-size: 32px;
    }

    .flights-table {
        width: 90%;
        margin: 30px auto;
        border-collapse: collapse;
        box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        border-radius: 10px;
        overflow: hidden;
        background-color: #fff;
    }

    .flights-table th, .flights-table td {
        padding: 15px;
        text-align: center;
    }

    .flights-table th {
        background-color: #003366;
        color: white;
        font-size: 16px;
    }

    .flights-table tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    .flights-table tr:hover {
        background-color: #d0e4ff;
        transform: scale(1.02);
        transition: all 0.3s ease;
    }

    .no-flights {
        text-align: center;
        font-size: 20px;
        color: #555;
        margin-top: 50px;
    }
    
    /* Button common style */
.btn {
    display: inline-block;
    padding: 12px 25px;
    margin: 20px 10px;
    font-size: 16px;
    font-weight: bold;
    color: #fff;
    background-color: #003366;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    text-decoration: none;
    transition: all 0.3s ease;
}

.btn:hover {
    background-color: #0055a5;
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(0,0,0,0.2);
}

/* Logout button specific */
.logout-btn {
    background-color: #cc0000;
}

.logout-btn:hover {
    background-color: #ff3333;
}
    

</style>
</head>
<body>

<jsp:include page="/components/header.jsp"></jsp:include>

<h2>Available Flights</h2>

<%
    List<Flight> flights = (List<Flight>) request.getAttribute("flightList");
    if(flights != null && !flights.isEmpty()){
%>
    <table class="flights-table">
        <tr>
            <th>Flight</th>
            <th>From</th>
            <th>To</th>
            <th>Departure</th>
            <th>Arrival</th>
            <th>Seats Available</th>
            <th>Class</th>
        </tr>
<%
        for(Flight f : flights){
%>
        <tr>
            <td><%= f.getFlightName() %></td>
            <td><%= f.getFromCity() %></td>
            <td><%= f.getToCity() %></td>
            <td><%= f.getDepartureTime() %></td>
            <td><%= f.getArrivalTime() %></td>
            <td><%= f.getSeatsAvailable() %></td>
            <td><%= f.getSeatType() %></td>
        </tr>
<%
        }
%>
    </table>
<%
    } else {
%>
    <div class="no-flights">
        No flights found!
    </div>
<%
    }
%>
   
   <div style="text-align:center; margin-top: 30px;">
    <form action="BookTicketServlet" method="post" style="display:inline;">
        <button type="submit" class="btn">BOOK TICKET</button>
    </form>

    <form action="LogoutServlet" method="post" style="display:inline;">
        <button type="submit" class="btn logout-btn">LOGOUT</button>
    </form>
</div>
</body>
</html>
