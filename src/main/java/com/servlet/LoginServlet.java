package com.servlet;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.util.DBConnection;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {
   try {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

       Connection con = DBConnection.getConnection();
       PreparedStatement ps = con.prepareStatement("Select * from user where u_name=? and pass=?");
       ps.setString(1, username);
       ps.setString(2, password);
       
       ResultSet rs= ps.executeQuery();
       
       if(rs.next()) {
    	   HttpSession session = request.getSession();
    	   session.setAttribute("username",username);
    	   response.sendRedirect(request.getContextPath()+"/components/home.jsp");
       }
       else {
    	   response.sendRedirect(request.getContextPath()+"/components/login.jsp?error=invalid");
       }
       con.close();
    }
    catch(Exception e) {
    	e.printStackTrace();
    }
}

}
