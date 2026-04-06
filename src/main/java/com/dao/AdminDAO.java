package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.model.Admin;
import com.model.User;
import com.utilitypackage.DBConnection;

public class AdminDAO {
	public Admin selectUser(Admin a) {
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement("select * from admin where adminname=? and password=?");
			ps.setString(1, a.getAdminname());
			ps.setString(2, a.getPassword());
			
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
			Admin a1=new Admin();
			a1.setAdminname(a.getAdminname());
			a1.setPassword(a.getPassword());
			a1.setEmail(a.getEmail());
			a1.setMobile(a.getMobile());
			System.out.println(a);
			}
				}catch(Exception e) {
					e.printStackTrace();
				}
		return a;
			}
}
