package com.food.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebListener;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.food.DaoImp.MenuImp;
import com.food.model.Cart;
import com.food.model.CartItem;
import com.food.model.Menu;


@WebServlet("/cart")
public class CartServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();
		Cart cart = (Cart)session.getAttribute("cart");
		Integer restaurantId= (Integer)session.getAttribute("restaurantId");
		Integer newRestaurantId = Integer.parseInt(req.getParameter("restaurantId"));

		if (cart == null || restaurantId == null || !restaurantId.equals(newRestaurantId)) {
		    cart = new Cart();
		    session.setAttribute("cart", cart);
		    session.setAttribute("restaurantId", newRestaurantId);
		}
		String  action = (String)req.getParameter("action");

		if(action.equalsIgnoreCase("add")) {
			addItemToCart(req,cart);
		}

		else if(action.equalsIgnoreCase("update")) {
			updateItemInCart(req,cart);
		}
		else if(action.equalsIgnoreCase("delete")){
			deleteItemInCart(req,cart);
		}
		RequestDispatcher rd = req.getRequestDispatcher("cart.jsp");
		rd.forward(req, resp);
	}



	private void deleteItemInCart(HttpServletRequest req, Cart cart) {
		int menuId = Integer.parseInt(req.getParameter("menuId"));
		cart.removeItemFromCart(menuId);
	}



	private void updateItemInCart(HttpServletRequest req, Cart cart) {
		int menuId = Integer.parseInt(req.getParameter("menuId"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));
		cart.updateItem(menuId, quantity);
	}



	private void addItemToCart(HttpServletRequest req, Cart cart) {
		MenuImp menuImp = new MenuImp();
		int quantity = Integer.parseInt(req.getParameter("quantity"));
		int menuId = Integer.parseInt(req.getParameter("menuId"));
		Menu menu = menuImp.getMenuByMenuId(menuId);
		CartItem newCartItem = new CartItem(menu.getMenuId(), menu.getRestaurantId(), menu.getItemName(), menu.getPrice(), quantity, menu.getImagePath());
		cart.addItemToCart(newCartItem);
	}

}
