
package com.food.DaoImp;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.*;
import com.food.model.User;
import com.food.util.DataBaseConnection;

public class UserImp implements UserDao{

public String ADD_USER = ("insert into user(user_name,email,Password,address,role,created_date,last_login_date) values (?,?,?,?,?,?,?)");	

public String GET_USER = ("select * from user where userId = ?");

public String GET_ALL_USER =("select * from user");

public String UPDATE_USER = ("update user set user_name = ?, email=?, Password=?, address=?, last_login_date=? where userId=?");

public String DELETE_USER = ("delete from user where userId = ?");

public String GET_USERBYEMAIL = ("select * from user where email=?");

	@Override
	public int  addUser(User user) {
		int value =0;
		try(Connection connection = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = connection.prepareStatement(ADD_USER);
			stmt.setString(1,user.getUserName());
			stmt.setString(2,user.getEmail());
			stmt.setString(3,user.getPassword());
			stmt.setString(4,user.getAddress());
			stmt.setString(5, user.getRole());
			stmt.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
			stmt.setTimestamp(7, new Timestamp(System.currentTimeMillis()));
			
			value = stmt.executeUpdate();

		} catch (SQLException | ClassNotFoundException e) {
			e.printStackTrace();
		}
		return value;
	}

	@Override
	public User getUser(int userId) {
		User user = null;
		try(Connection connection = DataBaseConnection.getConnection()) {
			
			PreparedStatement stmt = connection.prepareStatement(GET_USER);
			stmt.setInt(1, userId);
			ResultSet rs = stmt.executeQuery();
			
			while(rs.next()) {
				user = extractUserDetails(rs);
			}
		} catch (Exception e) {
	// TODO: handle exception
		}
		return user;
	}
	
	
	@Override
	public User getUserByEmail(String email) {
		User user = null;
		try(Connection connection = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = connection.prepareStatement(GET_USERBYEMAIL);
			stmt.setString(1, email);
			ResultSet rs = stmt.executeQuery();
			while(rs.next()) {
				user = extractUserDetails(rs);
			}
		} catch (Exception e) {
			System.out.println(e.getMessage());
		}
		return user;
	}
	
	
	@Override
	public List<User> getAllUsers() {
		ArrayList<User> al = new ArrayList<User>();
		try (Connection con = DataBaseConnection.getConnection();){
			PreparedStatement stmt = con.prepareStatement(GET_ALL_USER);
			ResultSet rs = stmt.executeQuery();
			while(rs.next()) {
				User user = extractUserDetails(rs);
				al.add(user);
			}
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return al;
	}

	@Override
	public void updateUser(User user) {
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(UPDATE_USER);
			stmt.setString(1,user.getUserName());
			stmt.setString(2,user.getEmail());
			stmt.setString(3,user.getPassword());
			stmt.setString(4,user.getAddress());
			stmt.setTimestamp(5, new Timestamp(System.currentTimeMillis()));
			stmt.setInt(6,user.getUserId());
			
			stmt.executeUpdate();
		}
		catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteUser(int id) {
		try (Connection con = DataBaseConnection.getConnection();){
			PreparedStatement stmt = con.prepareStatement(DELETE_USER);
			stmt.setInt(1, id);
			stmt.executeUpdate();
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}
	
	public static User extractUserDetails(ResultSet rs) throws SQLException {
			int id = rs.getInt("user_id");
			String name = rs.getString("user_name");
			String email = rs.getString("email");
			String password = rs.getString("Password");
			String address = rs.getString("address");
			String role = rs.getString("role");
			Timestamp createdTime = rs.getTimestamp("created_date");
			Timestamp lastlogin = rs.getTimestamp("last_login_date");
			User user = new User(id, name, email, password, address, role, createdTime, lastlogin);
			return user;
		}
	}
