package com.food.DaoImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import javax.xml.crypto.Data;

import com.food.DAO.RestaurantDAO;
import com.food.model.Restaurant;
import com.food.model.User;
import com.food.util.DataBaseConnection;

public class RestaurantImp implements RestaurantDAO{
	
	public String ADD_RES = ("insert into restaurant (res_name,cusine_type,rating,deliveryTime,address,image_path,is_active) values (?,?,?,?,?,?,?)");
	
	public String GET_RES = ("select * from restaurant where restaurantId = ?");
	
	public String ALL_RES = ("select * from restaurant");
	
	public String UPDATE_RES = ("update restaurant set res_name=?, cusine_type=?, rating=?,deliveryTime=?, address=?, image_path=?, is_active=? where restaurantId=?");

	public String DELETE_RES = ("delete from restaurant where restaurantId=?");
	@Override
	public void addRestaurant(Restaurant res) {
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(ADD_RES);
			stmt.setString(1, res.getRes_name());
			stmt.setString(2, res.getCusineType());
			stmt.setFloat(3, res.getRating());
			stmt.setInt(4, res.getDeliveryTime());
			stmt.setString(5, res.getAddress());
			stmt.setString(6, res.getImagePath());
			stmt.setBoolean(7, res.isActive());
			
			stmt.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (ClassNotFoundException e1) {
			// TODO Auto-generated catch block
			e1.printStackTrace();
		}
	}

	@Override
	public Restaurant getRestaurant(int id) {
		Restaurant restaurant = null;
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(GET_RES);
			stmt.setInt(1, id);
			ResultSet rs= stmt.executeQuery();
			while(rs.next()) {
				restaurant = extractRestaurant(rs);
			}
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return restaurant;
	}

	@Override
	public List<Restaurant> getAllRestaurant() {
		List<Restaurant> al = new ArrayList<Restaurant>();
		try {
			Connection con = DataBaseConnection.getConnection();
			PreparedStatement stmt = con.prepareStatement(ALL_RES);
			ResultSet resultSet = stmt.executeQuery();
			while(resultSet.next()){
				al.add(extractRestaurant(resultSet));
			}
		} catch (SQLException | ClassNotFoundException e) {
			e.getMessage();
		}
		return al;
	}

	@Override
	public void updateRestaurant(Restaurant res) {
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(UPDATE_RES);
			stmt.setString(1, res.getRes_name());
			stmt.setString(2, res.getCusineType());
			stmt.setFloat(3, res.getRating());
			stmt.setInt(4, res.getDeliveryTime());
			stmt.setString(5, res.getAddress());
			stmt.setString(6, res.getImagePath());
			stmt.setBoolean(7, res.isActive());
			stmt.setInt(8, res.getRestaurantID());
			System.out.println("not updated");
			stmt.executeUpdate();
			System.out.println("updated");
		}
		catch(Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteRestaurant(int id) {
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(DELETE_RES);
			stmt.setInt(1, id);
			stmt.executeUpdate();
		}
		catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	public static Restaurant extractRestaurant(ResultSet rs) throws SQLException {
		int id = rs.getInt("RestaurantID");
		String name = rs.getString("res_name");
		String cusine = rs.getString("cusine_type");
		float  rating= rs.getFloat("rating");
		int deliveryTime = rs.getInt("deliveryTime");
		String address = rs.getString("address");
		String image = rs.getString("image_path");
		boolean isActive = rs.getBoolean("is_active");
		Restaurant res = new Restaurant(id,name,cusine,rating,deliveryTime,address,image,isActive);
		return res;
	}
}
