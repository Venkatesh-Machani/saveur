package com.food.DaoImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.MenuDAO;
import com.food.model.Menu;
import com.food.model.OrderItem;
import com.food.util.DataBaseConnection;

public class MenuImp implements MenuDAO{

	public String ADD_MENU = ("insert into menu (restaurantId, itemName, description,price, isAvailable, imagePath) values (?,?,?,?,?,?)");
	
	public String GET_MENU = ("select * from menu where restaurantId= ?");
	
	public String GET_MENU_BY_ID = ("select * from menu where menuId= ?");
	
	public String GET_ALL_MENUS = ("select * from menu");

	public String UPDATE_MENU = ("update menu set itemName=?, description=?, price=? ,isAvailable=?, imagePath=? where menuId=?");
	
	public String DELETE_MENU = ("delete from menu where menuId = ?");
	
	
	@Override
	public void addMenu(Menu menu) {
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(ADD_MENU);
			stmt.setInt(1, menu.getRestaurantId());
			stmt.setString(2,menu.getItemName());
			stmt.setString(3, menu.getDescription());
			stmt.setDouble(4,menu.getPrice());		
			stmt.setBoolean(5, menu.isAvailable());
			stmt.setString(6, menu.getImagePath());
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
	public List<Menu> getMenu(int restaurantId) {
		Menu details = null;
		ArrayList<Menu> al = new ArrayList<Menu>();
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(GET_MENU);
			stmt.setInt(1, restaurantId);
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
	public List<Menu> getAllMenu() {
		ArrayList<Menu> al = new ArrayList<Menu>();
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(GET_ALL_MENUS);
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
	public Menu getMenuByMenuId(int menuId) {
		Menu menu =null;
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(GET_MENU_BY_ID);
			stmt.setInt(1, menuId);
			ResultSet resultSet = stmt.executeQuery();
			while(resultSet.next()) {
				menu = extractDetails(resultSet);
			}
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return menu;
	}

	@Override
	public void updateMenu(Menu menu) {
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(UPDATE_MENU);
			stmt.setString(1, menu.getItemName());
			stmt.setString(2, menu.getDescription());
			stmt.setDouble(3, menu.getPrice());
			stmt.setBoolean(4, menu.isAvailable());
			stmt.setString(5, menu.getImagePath());
			stmt.setInt(6, menu.getMenuId());
			stmt.executeUpdate();
			
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	@Override
	public void deleteMenu(int menuId) {
		try(Connection con = DataBaseConnection.getConnection()) {
			PreparedStatement stmt = con.prepareStatement(DELETE_MENU);
			stmt.setInt(1, menuId);
			stmt.executeUpdate();
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	private Menu extractDetails(ResultSet rs) throws SQLException {
		int menuId = rs.getInt("menuID");
		int resId = rs.getInt("restaurantID");
		String itemName = rs.getString("itemName");
		String description = rs.getString("description");
		double price = rs.getDouble("price");
		boolean isAvailable = rs.getBoolean("isAvailable");
		String imagePath = rs.getString("imagePath");
		Menu  menu= new Menu(menuId, resId, itemName, description, price, isAvailable, imagePath);
		return menu;
	}

}
