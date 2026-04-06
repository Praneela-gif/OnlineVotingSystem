package com.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.model.User_Vote;
import com.utilitypackage.DBConnection;

public class VoteDAO {

    // ✅ Create (Insert Vote)
    public boolean castVote(int userid, int constid) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "INSERT INTO user_vote (userid, constid) VALUES (?, ?)")) {
            ps.setInt(1, userid);
            ps.setInt(2, constid);
            int n = ps.executeUpdate();
            return n > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ✅ Read (Get single vote by sno)
    public User_Vote getVoteById(int sno) {
        User_Vote vote = null;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM user_vote WHERE sno=?")) {
            ps.setInt(1, sno);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                vote = new User_Vote();
                vote.setSno(rs.getInt("sno"));
                vote.setUserid(rs.getInt("userid"));
                vote.setConstid(rs.getInt("constid"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return vote;
    }

    // ✅ Read (Get all votes)
    public List<User_Vote> getAllVotes() {
        List<User_Vote> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM user_vote")) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                User_Vote vote = new User_Vote();
                vote.setSno(rs.getInt("sno"));
                vote.setUserid(rs.getInt("userid"));
                vote.setConstid(rs.getInt("constid"));
                list.add(vote);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ✅ Update (Modify vote details)
    public boolean updateVote(User_Vote vote) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "UPDATE user_vote SET userid=?, constid=? WHERE sno=?")) {
            ps.setInt(1, vote.getUserid());
            ps.setInt(2, vote.getConstid());
            ps.setInt(3, vote.getSno());
            int n = ps.executeUpdate();
            return n > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ✅ Delete (Remove vote by sno)
    public boolean deleteVote(int sno) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM user_vote WHERE sno=?")) {
            ps.setInt(1, sno);
            int n = ps.executeUpdate();
            return n > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ✅ Check if user has already voted
    public boolean hasUserVoted(int userid) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM user_vote WHERE userid=?")) {
            ps.setInt(1, userid);
            ResultSet rs = ps.executeQuery();
            return rs.next(); // true if record exists
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // ✅ Read (Get vote details by userid)
    public User_Vote getVoteByUserId(int userid) {
        User_Vote vote = null;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM user_vote WHERE userid=?")) {
            ps.setInt(1, userid);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                vote = new User_Vote();
                vote.setSno(rs.getInt("sno"));
                vote.setUserid(rs.getInt("userid"));
                vote.setConstid(rs.getInt("constid"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return vote;
    }

    // ✅ Update (Update vote by userid)
    public boolean updateVoteByUserId(int userid, int newConstid) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE user_vote SET constid=? WHERE userid=?")) {
            ps.setInt(1, newConstid);
            ps.setInt(2, userid);
            int n = ps.executeUpdate();
            return n > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

}
