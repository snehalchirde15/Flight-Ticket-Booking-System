package com.servlet;

import jakarta.servlet.ServletException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.util.DBConnection;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String f_name = request.getParameter("FirstName");
        String l_name = request.getParameter("LastName");
        String phone  = request.getParameter("PhoneNumber");
        String u_name = request.getParameter("UserName");
        String pass   = request.getParameter("Password");

        System.out.println("Servlet called");
        System.out.println(f_name);
        System.out.println(l_name);
        System.out.println(phone);
        System.out.println(u_name);
        System.out.println(pass);

        
       
        
        try {
        	Connection con = DBConnection.getConnection();
        	
        	PreparedStatement ps = con.prepareStatement("INSERT INTO user(f_name,l_name,phone,u_name,pass)VALUES(?,?,?,?,?)");
        	
        	ps.setString(1, f_name);
        	ps.setString(2, l_name);
        	ps.setString(3, phone);
        	ps.setString(4, u_name);
        	ps.setString(5, pass);
        	
        	int result=ps.executeUpdate();
        	
        	if(result >0) {
        		 response.sendRedirect(request.getContextPath() + "/components/login.jsp");
        	}
        	else {
        		response.sendRedirect(request.getContextPath()+ "/components/register.jsp");
        	}
        }
        catch(Exception ex){
        	ex.printStackTrace();
        }
    }
}
