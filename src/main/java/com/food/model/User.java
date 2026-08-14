package com.food.model;

import java.sql.Timestamp;
import java.util.Date;

public class User {
	private int userId;
	private String userName;
	private String email;
	private String password;
	private String address;
	private String role;
	private Timestamp createdDate;
	private Timestamp lastLoginDate;

	/**
	 * @param userId
	 * @param userName
	 * @param password
	 * @param email
	 * @param address
	 * @param role
	 * @param createdDate
	 * @param lastLoginDate
	 */
	public User(int userId, String userName, String email, String password, String address, String role,
			Timestamp createdDate, Timestamp lastLoginDate) {
		super();
		this.userId = userId;
		this.userName = userName;
		this.email = email;
		this.password = password;
		this.address = address;
		this.role = role;
		this.createdDate = createdDate;
		this.lastLoginDate = lastLoginDate;
	}
	
	
	
	/**
	 * @param userName
	 * @param password
	 * @param email
	 * @param address
	 * @param role
	 * @param createdDate
	 * @param lastLoginDate
	 */
	public User(String userName, String email, String password, String address, String role, Timestamp createdDate,
			Timestamp lastLoginDate) {
		super();
		this.userName = userName;
		this.email = email;
		this.password = password;
		this.address = address;
		this.role = role;
		this.createdDate = createdDate;
		this.lastLoginDate = lastLoginDate;
	}



	/**
	 * @param userName
	 * @param password
	 * @param email
	 * @param address
	 * @param role
	 */
	public User(String userName, String email, String password, String address, String role) {
		super();
		this.userName = userName;
		this.password = password;
		this.email = email;
		this.address = address;
		this.role = role;
	}



	public User() {
		// TODO Auto-generated constructor stub
	}



	/**
	 * @return the userId
	 */
	public int getUserId() {
		return userId;
	}
	/**
	 * @param userId the userId to set
	 */
	public void setUserId(int userId) {
		this.userId = userId;
	}
	/**
	 * @return the userName
	 */
	public String getUserName() {
		return userName;
	}
	/**
	 * @param userName the userName to set
	 * @return 
	 */
	public void setUserName(String userName) {
		this.userName = userName;
	}
	/**
	 * @return the password
	 */
	public String getPassword() {
		return password;
	}
	/**
	 * @param password the password to set
	 */
	public void setPassword(String password) {
		this.password = password;
	}
	/**
	 * @return the email
	 */
	public String getEmail() {
		return email;
	}
	/**
	 * @param email the email to set
	 */
	public void setEmail(String email) {
		this.email = email;
	}
	/**
	 * @return the address
	 */
	public String getAddress() {
		return address;
	}
	/**
	 * @param address the address to set
	 */
	public void setAddress(String address) {
		this.address = address;
	}
	/**
	 * @return the role
	 */
	public String getRole() {
		return role;
	}
	/**
	 * @param role the role to set
	 */
	public void setRole(String role) {
		this.role = role;
	}
	/**
	 * @return the createdDate
	 */
	public Timestamp getCreatedDate() {
		return createdDate;
	}
	/**
	 * @param createdDate the createdDate to set
	 */
	public void setCreatedDate(Timestamp createdDate) {
		this.createdDate = createdDate;
	}
	/**
	 * @return the lastLoginDate
	 */
	public Timestamp getLastLoginDate() {
		return lastLoginDate;
	}
	/**
	 * @param lastLoginDate the lastLoginDate to set
	 */
	public void setLastLoginDate(Timestamp lastLoginDate) {
		this.lastLoginDate = lastLoginDate;
	}



	@Override
	public String toString() {
		return "User [userId=" + userId + ", userName=" + userName + ", password=" + password + ", email=" + email
				+ ", address=" + address + ", role=" + role + ", createdDate=" + createdDate + ", lastLoginDate="
				+ lastLoginDate + "]";
	}
	
	
}
