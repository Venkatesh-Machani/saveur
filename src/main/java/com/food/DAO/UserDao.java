package com.food.DAO;

import java.util.List;

import com.food.model.User;

public interface UserDao { 
	int addUser(User user);
	User getUser(int id);
	List<User> getAllUsers();
	void updateUser(User user);
	void deleteUser(int id);
	User getUserByEmail(String email);
}
