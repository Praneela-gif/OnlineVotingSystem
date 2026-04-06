package com.utilitypackage;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

	

	public static Connection getConnection() {
		 Connection con = null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/b56", "root", "root");
			System.out.println("Connected: " + (con != null));
		} catch (Exception e) {
			e.printStackTrace(); // Better error message
		}
		return con;
	}
}
