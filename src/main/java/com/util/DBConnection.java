package com.util;
import java.sql.*;

public class DBConnection {

	private static final String url="jdbc:mysql://localhost:3306/ticket";
	private static final String user="root";
	private static final String password="root";
	
	public static Connection getConnection() {
		 
		Connection con = null;
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con= DriverManager.getConnection(url,user,password);
			
			 if (con != null) {
		            System.out.println("✅ Database Connected Successfully");
		        }
		}catch(Exception e) {
			System.out.println("❌ Database Connection Failed");
			e.printStackTrace();
		}
		
		return con;
	}
	

}
