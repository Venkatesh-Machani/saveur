package com.food.DaoImp;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.OrderDAO;
import com.food.model.Order;
import com.food.util.DataBaseConnection;

public class OrderImp implements OrderDAO{

	public String ADD_ORDER = ("insert into ordertable (userId,restaurantId,orderDate,totalAmount,status,paymentMethod) values (?,?,?,?,?,?)");
	
	public String GET_ORDER = ("select * from ordertable where order orderId = ?");
	
	public String GET_ALL_ORDERS = ("select * from ordertable");
	
	public String GET_ALL_ORDERS_OF_USER = ("select * from ordertable where userId=?");
	
	public String UPDATE_ORDER = ("update ordertable set userId=?, restaurantId=?, totalAmount=?, status=?, paymentMethod=? where orderId=?");
	
	public String DELETE_ORDER = ("delete from ordertable where orderId = ?");
	@Override
	public void addOrder(Order order) {
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(ADD_ORDER);
			stmt.setInt(1, order.getUserId());
			stmt.setInt(2, order.getResId());
			stmt.setTimestamp(3, new Timestamp(System.currentTimeMillis()));
			stmt.setDouble(4, order.getTotalAmount());
			stmt.setString(5, order.getStatus());
			stmt.setString(6, order.getPaymentMethod());
			
			stmt.executeQuery();
			
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	@Override
	public int addOrderAndGetKey(Order order) {
		int orderId=0;
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(ADD_ORDER,Statement.RETURN_GENERATED_KEYS);
			stmt.setInt(1, order.getUserId());
			stmt.setInt(2, order.getResId());
			stmt.setTimestamp(3, new Timestamp(System.currentTimeMillis()));
			stmt.setDouble(4, order.getTotalAmount());
			stmt.setString(5, order.getStatus());
			stmt.setString(6, order.getPaymentMethod());
			stmt.executeUpdate();
			ResultSet generatedKeys = stmt.getGeneratedKeys();
			while(generatedKeys.next()) {
				orderId = generatedKeys.getInt(1);
			}
			
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return orderId;
	}


	@Override
	public Order getOrder(int orderId) {
		Order order = null;
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(GET_ORDER);
			stmt.setInt(1, orderId);
			ResultSet resultSet = stmt.executeQuery();
			while(resultSet.next()) {
				order = extractDetails(resultSet);
			}
		} catch (SQLException | ClassNotFoundException e) {
			e.printStackTrace();
		}
		return order;
	}

	@Override
	public List<Order> getAllOrders() {
		ArrayList<Order> al = new ArrayList<Order>();
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(GET_ALL_ORDERS);
			ResultSet resultSet = stmt.executeQuery();
			while(resultSet.next()) {
				al.add(extractDetails(resultSet));
			}
			
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return al;
	}
	
	

	@Override
	public List<Order> getAllOrdersOfUser(int userId) {
		ArrayList<Order> al = new ArrayList<Order>();
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(GET_ALL_ORDERS_OF_USER);
			stmt.setInt(1,userId);
			ResultSet resultSet = stmt.executeQuery();
			while(resultSet.next()) {
				al.add(extractDetails(resultSet));
			}
			
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return al;
	}


	@Override
	public void updateOrder(Order order) {
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(UPDATE_ORDER);
			stmt.setInt(1, order.getUserId());
			stmt.setInt(2, order.getResId());
			stmt.setDouble(3, order.getTotalAmount());
			stmt.setString(4, order.getStatus());
			stmt.setString(5, order.getPaymentMethod());
			stmt.setInt(6, order.getOrderId());
			stmt.executeUpdate();
			
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	@Override
	public void deleteOder(int id) {
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(DELETE_ORDER);
			stmt.setInt(1, id);
			stmt.executeUpdate();
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	private Order extractDetails(ResultSet rs) throws SQLException {
		int orderId = rs.getInt("orderID");
		int userId = rs.getInt("userID");
		int resId = rs.getInt("RestaurantID");
		Timestamp orderDate = rs.getTimestamp("orderDate");
		double amount = rs.getDouble("totalAmount");
		String status = rs.getString("status");
		String method = rs.getString("paymentMethod");
		Order order = new Order(orderId, userId, resId, orderDate, amount, status, method);
		return order;
	}


}
