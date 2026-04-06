package com.dao;

import java.util.List;

import com.model.User;

public interface IUserDAO {

	public boolean insertUser(User u);
	public User selectUser(User u);
	public List<User> getAllUsers();
	public User getUserById(int id);
	//public boolean deleteUserById(int id);
	//public boolean hasUserVoted(int id);
	//public boolean updateUser(User u);
	public int getVotersPolled();
	public boolean isUserExists(String email, String username);
}
