package com.servlet;

import com.model.Flight;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.util.DBConnection;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

     
        String from = request.getParameter("from");
        String to = request.getParameter("to");

        List<Flight> flightList = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM flight WHERE from_city=? AND to_city=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, from);
            ps.setString(2, to);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Flight flight = new Flight();  
                flight.setFlightName(rs.getString("flight_name"));
                flight.setFromCity(rs.getString("from_city"));
                flight.setToCity(rs.getString("to_city"));
                flight.setDepartureTime(rs.getString("departure_time"));
                flight.setArrivalTime(rs.getString("arrival_time"));
                flight.setSeatType(rs.getString("seat_type"));
                flight.setSeatsAvailable(rs.getInt("seats_available"));

                flightList.add(flight);
            }

            request.setAttribute("flightList", flightList);
            request.getRequestDispatcher("/components/search.jsp").forward(request, response);


        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }
}
