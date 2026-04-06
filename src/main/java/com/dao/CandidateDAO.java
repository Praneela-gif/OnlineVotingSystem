package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.model.Candidate;
import com.model.Constituency;
import com.model.User;
import com.utilitypackage.DBConnection;

public class CandidateDAO implements ICandidateDAO {
	
	public boolean insertCandidate(Candidate c) {
		boolean status = false;
		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement(
				    "INSERT INTO candidate1 (cname, password, email, partyname, mobile, constid, votes) VALUES (?, ?, ?, ?, ?, ?, ?)"
				);
				ps.setString(1, c.getCname());
				ps.setString(2, c.getPassword());
				ps.setString(3, c.getEmail());
				ps.setString(4, c.getPartyname());
				ps.setLong(5, c.getMobile());
				ps.setInt(6, c.getConstid());
				ps.setInt(7, c.getVotes()); // ← include votes


			int n = ps.executeUpdate();
			if (n > 0) {
				status = true;
				System.out.println("Inserted " + n + " row(s)");
			}
			con.close();
		} catch (Exception e) {
			e.printStackTrace(); // ← make sure to check logs!
		}
		return status;
	}

//	@Override
//	public Candidate selectCandidate(Candidate c) {
//		try {
//			Connection con = DBConnection.getConnection();
//			PreparedStatement ps = con.prepareStatement("select * from candidate1 where cname=? and password=?");
//			ps.setString(1, c.getCname());
//			ps.setString(2, c.getPassword());
//			ResultSet rs = ps.executeQuery();
//			if (rs.next()) {
//			    Candidate c1 = new Candidate();
//			    c1.setCanditid(rs.getInt("canditid"));
//			    c1.setCname(rs.getString("cname"));
//			    c1.setPassword(rs.getString("password"));
//			    c1.setEmail(rs.getString("email"));
//			    c1.setPartyname(rs.getString("partyname"));
//			    c1.setMobile(rs.getLong("mobile"));
//			    c1.setConstid(rs.getInt("constid"));
//			    c1.setVotes(rs.getInt("votes")); // ← add this
//			    return c1;
//			}
//
//			
//		} catch (Exception e) {
//			e.printStackTrace();
//		}
//		return null;
//	}

	@Override
	public List<Candidate> getAllCandidates() {
	    List<Candidate> canditList = new ArrayList<>();
	   
	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement("SELECT * from candidate1");
	         ResultSet rs = ps.executeQuery()) {

	        while (rs.next()) {
	            Candidate c = new Candidate();
	            c.setCanditid(rs.getInt("canditid"));
	            c.setCname(rs.getString("cname"));
	            c.setPartyname(rs.getString("partyname"));
	            c.setEmail(rs.getString("email"));
	            c.setMobile(rs.getLong("mobile"));
	            c.setConstid(rs.getInt("constid"));
	            c.setVotes(rs.getInt("votes"));

	           
	            canditList.add(c);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return canditList;
	}


	public Candidate getCandidateById(int id) {
		Candidate c = null;
		try (Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement( "SELECT * FROM candidate1 WHERE canditid = ?")) {

			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					c = new Candidate();
					c.setCanditid(rs.getInt("canditid"));
					c.setCname(rs.getString("cname"));
					c.setPartyname(rs.getString("partyname"));
					c.setEmail(rs.getString("email"));
					c.setMobile(rs.getLong("mobile"));
					c.setConstid(rs.getInt("constid"));
					c.setVotes(rs.getInt("votes"));

				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return c;
	}

	public boolean updateCandidate(Candidate c) {
		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement( "UPDATE candidate1 SET cname = ?, partyname = ?, email = ?, mobile = ?,constid=?,votes=? WHERE canditid = ?")) {

			ps.setString(1, c.getCname());
			ps.setString(2, c.getPartyname());
			ps.setString(3, c.getEmail());
			ps.setLong(4, c.getMobile());
			ps.setInt(5, c.getConstid());
			ps.setInt(6, c.getVotes());
			ps.setInt(7, c.getCanditid());

			return ps.executeUpdate() > 0;
		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	public boolean deleteCandidate(int id) {
		   boolean status = false;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM candidate1 WHERE canditid = ?")) {

            ps.setInt(1, id);
            status = ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return status;

}
	public List<Candidate> getCandidatesByConstituency(int constid) {
	    List<Candidate> list = new ArrayList<>();
	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement("SELECT * FROM candidate1 WHERE constid = ?")) {
	        ps.setInt(1, constid);
	        ResultSet rs = ps.executeQuery();
	        while (rs.next()) {
	            Candidate c = new Candidate();
	            c.setCanditid(rs.getInt("canditid"));
	            c.setCname(rs.getString("cname"));
	            c.setPartyname(rs.getString("partyname"));
	            c.setVotes(rs.getInt("votes"));

	            list.add(c);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}
	public  boolean incrementVote(int candidateId) {
	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(
	             "UPDATE candidate1 SET votes = votes + 1 WHERE canditid = ?"
	         )) {
	        ps.setInt(1, candidateId);

	        return ps.executeUpdate() > 0;
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return false;
	}

}

