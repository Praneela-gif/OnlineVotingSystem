package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.User;
import com.utilitypackage.DBConnection;

public class UserDAO implements IUserDAO {
    private boolean status = false;

    // Insert new user
    @Override
    public boolean insertUser(User u) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO user1 (fullname, username, password, age, email, mobile, constid) VALUES (?, ?, ?, ?, ?, ?, ?)"
            );
            ps.setString(1, u.getFullname());
            ps.setString(2, u.getUsername());
            ps.setString(3, u.getPassword());
            ps.setInt(4, u.getAge());
            ps.setString(5, u.getEmail());
            ps.setLong(6, u.getMobile());
            ps.setInt(7, u.getConstid());

            int n = ps.executeUpdate();
            if (n > 0) {
                status = true;
                System.out.println(n + " row(s) inserted");
            } else {
                System.out.println("Insert failed!");
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Insert failed: " + e.getMessage());
        }
        return status;
    }

    // Validate login
    @Override
    public User selectUser(User u) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM user1 WHERE username=? AND password=?");
            ps.setString(1, u.getUsername());
            ps.setString(2, u.getPassword());

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                User u1 = new User();
                u1.setUserid(rs.getInt("userid"));
                u1.setFullname(rs.getString("fullname"));
                u1.setUsername(rs.getString("username"));
                u1.setPassword(rs.getString("password"));
                u1.setAge(rs.getInt("age"));
                u1.setEmail(rs.getString("email"));
                u1.setMobile(rs.getLong("mobile"));
                u1.setConstid(rs.getInt("constid"));
                return u1;
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // Get all users
    @Override
    public List<User> getAllUsers() {
        List<User> userList = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
            	    "SELECT u.*, c.conname FROM user1 as u LEFT JOIN constituency as c ON u.constid = c.constid");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                User u1 = new User();
                u1.setUserid(rs.getInt("userid"));
                u1.setFullname(rs.getString("fullname"));
                u1.setUsername(rs.getString("username"));
                u1.setPassword(rs.getString("password"));
                u1.setAge(rs.getInt("age"));
                u1.setEmail(rs.getString("email"));
                u1.setMobile(rs.getLong("mobile"));
                u1.setConstid(rs.getInt("constid"));
                userList.add(u1);
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return userList;
    }

    // Delete user by ID
//    public boolean deleteUserById(int id) {
//        try {
//            Connection con = DBConnection.getConnection();
//            PreparedStatement ps = con.prepareStatement("DELETE FROM user1 WHERE userid=?");
//            ps.setInt(1, id);
//            int n = ps.executeUpdate();
//            if (n > 0) {
//                status = true;
//                System.out.println("User deleted successfully");
//            } else {
//                System.out.println("User not found");
//            }
//            con.close();
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//        return status;
//    }

    // Update user
//    public boolean updateUser(User u) {
//        boolean status = false;
//        try {
//            Connection con = DBConnection.getConnection();
//            PreparedStatement ps = con.prepareStatement(
//                "UPDATE user1 SET password=?, fullname=?, username=?, age=?, email=?, mobile=?, constid=? WHERE userid=?"
//            );
//            ps.setString(1, u.getPassword());
//            ps.setString(2, u.getFullname());
//            ps.setString(3, u.getUsername());
//            ps.setInt(4, u.getAge());
//            ps.setString(5, u.getEmail());
//            ps.setLong(6, u.getMobile());
//            ps.setInt(7, u.getConstid());
//            ps.setInt(8, u.getUserid());
//
//            int n = ps.executeUpdate();
//            if (n > 0) {
//                status = true;
//                System.out.println("User updated successfully");
//            } else {
//                System.out.println("Update failed");
//            }
//            con.close();
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//        return status;
//    }

    // Get user by ID
    @Override
    public User getUserById(int id) {
        User u = null;
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM user1 WHERE userid = ?");
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                u = new User();
                u.setUserid(rs.getInt("userid"));
                u.setFullname(rs.getString("fullname"));
                u.setAge(rs.getInt("age"));
                u.setMobile(rs.getLong("mobile"));
                u.setUsername(rs.getString("username"));
                u.setEmail(rs.getString("email"));
                u.setPassword(rs.getString("password"));
                u.setConstid(rs.getInt("constid"));
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return u;
    }

//    @Override
//    public boolean isUserExists(String email, String username) {
//        boolean exists = false;
//        try {
//            Connection con = DBConnection.getConnection();
//            PreparedStatement ps = con.prepareStatement("SELECT * FROM user1 WHERE email=? OR username=?");
//            ps.setString(1, email);
//            ps.setString(2, username);
//            ResultSet rs = ps.executeQuery();
//            if (rs.next()) {
//                exists = true;
//            }
//            con.close();
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//        return exists;
//    }

    @Override
    public int getVotersPolled() {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM user_vote"; // counting total votes cast

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                count = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }


	@Override
	public boolean isUserExists(String email, String username) {
		// TODO Auto-generated method stub
		return false;
	}

//	@Override
//	public boolean hasUserVoted(int id) {
//
//		return false;
//	}
}
