package com.food.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DataBaseConnection {
public static final String URL = "jdbc:mysql://localhost:3306/food_app";
public static final String User ="root";
public static final String PASSWORD = "root@1907";
static Connection connection;

public static Connection getConnection() throws ClassNotFoundException{
		try {
            Class.forName("com.mysql.cj.jdbc.Driver");   // Load MySQL driver
			connection = DriverManager.getConnection(URL,User,PASSWORD);
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			System.out.println(e.getMessage());
		}
		return connection;
	}
}
