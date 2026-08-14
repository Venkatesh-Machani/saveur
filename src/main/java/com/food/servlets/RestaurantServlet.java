package com.food.servlets;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.food.DaoImp.RestaurantImp;
import com.food.model.Restaurant;

@WebServlet("/Restaurant")
public class RestaurantServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		RestaurantImp restaurantImp = new RestaurantImp();
		List<Restaurant> restaurants = restaurantImp.getAllRestaurant();

		req.setAttribute("allRestaurants", restaurants);

		RequestDispatcher rd = req.getRequestDispatcher("homepage.jsp");
		rd.forward(req, resp);
	}

}
