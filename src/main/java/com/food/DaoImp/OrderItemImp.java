package com.food.DaoImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.OrderItemDAO;
import com.food.model.Order;
import com.food.model.OrderItem;
import com.food.util.DataBaseConnection;

public class OrderItemImp implements OrderItemDAO {

	public String ADD_ORDERITEM = ("insert into orderitem (orderId,menuId,quantity,itemTotal) values (?,?,?,?)");
	
	public String GET_ORDERITEM = ("select * from orderitem where orderItemId = ?");
	
	public String GET_ALL_ORDERITEMS = ("select * from orderitem");

	public String UPDATE_ORDERITEMS = ("update orderitem set quantity=?, itemTotal=? where orderItemId=?");
	
	public String DELETE_ORDERITEM = ("delete from orderitem where orderItemId = ?");



	@Override
	public void addOrderItem(OrderItem item) {
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(ADD_ORDERITEM);
			stmt.setInt(1, item.getOrderId());
			stmt.setInt(2, item.getMenuId());
			stmt.setInt(3, item.getQuantity());
			stmt.setDouble(4,item.getItemTotal());			
			stmt.executeUpdate();
			
		} catch (SQLException | ClassNotFoundException e) {
			System.out.println(e.getMessage());
		}
	}

	@Override
	public OrderItem getOrderItem(int orderId) {
		OrderItem details = null;
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(GET_ORDERITEM);
			stmt.setInt(1, orderId);
			ResultSet rs = stmt.executeQuery();
			while(rs.next()) {
				 details = extractDetails(rs);
			}

		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return details;
	}

	@Override
	public List<OrderItem> getAllOrders() {
		ArrayList<OrderItem> al = new ArrayList<OrderItem>();
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(GET_ALL_ORDERITEMS);
			ResultSet rs = stmt.executeQuery();
			while(rs.next()) {
				  al.add(extractDetails(rs));
			}

		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return al;
	}

	@Override
	public void updateOrderItem(OrderItem orderItem) {
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(UPDATE_ORDERITEMS);
			stmt.setInt(1, orderItem.getQuantity());
			stmt.setDouble(2, orderItem.getItemTotal());
			stmt.setInt(3, orderItem.getOrderItemId());
			stmt.executeUpdate();
			
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	@Override
	public void deleteOderItem(int orderId) {
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(DELETE_ORDERITEM);
			stmt.setInt(1, orderId);
			stmt.executeUpdate();
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	private OrderItem extractDetails(ResultSet rs) throws SQLException {
		int itemId = rs.getInt("orderItemId");
		int orderId = rs.getInt("orderId");
		int menuId = rs.getInt("menuId");
		int quantity = rs.getInt("quantity");
		double itemTotal = rs.getDouble("itemTotal");
		OrderItem order = new OrderItem(itemId, orderId, menuId, quantity, itemTotal);
		return order;
	}

}
