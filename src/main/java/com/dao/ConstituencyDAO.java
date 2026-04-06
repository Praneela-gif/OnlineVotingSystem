package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.model.Candidate;
import com.model.Constituency;
import com.utilitypackage.DBConnection;

public class ConstituencyDAO {

	public boolean addConstituency(String conname) {
        try {
        	Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement("INSERT INTO constituency(conname) VALUES(?)"); 
            ps.setString(1, conname);
            int n= ps.executeUpdate();
            if(n>0) {
            	System.out.println(n+" row(s) inserted successfully");
            }else {
            	System.out.println("something went wrong");

            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
	public List<Constituency> getAllConstituencies() {
	    List<Constituency> list = new ArrayList<>();

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement("SELECT * FROM constituency ");
	         ResultSet rs = ps.executeQuery()) {

	        while (rs.next()) {
	            Constituency obj = new Constituency();
	            obj.setConstid(rs.getInt("constid"));
	            obj.setConname(rs.getString("conname"));
	            list.add(obj);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}
	public Constituency getConstituencyById(int id) {
		Constituency c = null;
		try (Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement( "SELECT * FROM constituency WHERE constid = ?")) {

			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					c = new Constituency();
					c.setConstid(rs.getInt("constid"));
					c.setConname(rs.getString("conname"));
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return c;
	}
	public boolean updateConstituency(Constituency c) {
	    try (Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(
	                "UPDATE constituency SET conname = ? WHERE constid = ?")) {

	           ps.setString(1, c.getConname());   // ✅ conname first
	           ps.setInt(2, c.getConstid());      // ✅ constid second

	           int n = ps.executeUpdate();
	           if (n > 0) {
	               System.out.println("Details updated successfully");
	               return true;   // ✅ return true if update successful
	           } else {
	               System.out.println("Details not updated");
	           }
	       } catch (SQLException e) {
	           e.printStackTrace();
	       }
	       return false;
	   }

	public boolean deleteConstituency(int constid) {
	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement("DELETE FROM constituency WHERE constid = ?")) {

	        ps.setInt(1, constid);

	        int n = ps.executeUpdate();
	        if (n > 0) {
	            System.out.println("Constituency deleted successfully");
	            return true;
	        } else {
	            System.out.println("Constituency not deleted");
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return false;
	}

}
