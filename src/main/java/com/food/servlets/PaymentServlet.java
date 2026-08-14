package com.food.servlets;

import java.io.IOException;
import java.lang.ProcessBuilder.Redirect;
import java.sql.Timestamp;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.catalina.ha.backend.Sender;

import com.food.DaoImp.OrderImp;
import com.food.DaoImp.OrderItemImp;
import com.food.model.Cart;
import com.food.model.CartItem;
import com.food.model.Order;
import com.food.model.OrderItem;
import com.food.model.User;

@WebServlet("/payment")
public class PaymentServlet extends HttpServlet{
		
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		User user = (User)session.getAttribute("user");
		Cart cart = (Cart)session.getAttribute("cart");
		String paymentMethod = req.getParameter("paymentMethod");
		session.setAttribute("paymentMethod", paymentMethod);
		if(user != null) {
			if(cart != null && !cart.getItems().isEmpty()) {
				int userId = user.getUserId();
				Integer restaurantId = (Integer)session.getAttribute("restaurantId");
				double grandTotal = (double)session.getAttribute("grandTotal");
				String status = "pending";
				Order order = new Order(userId, restaurantId,new Timestamp(System.currentTimeMillis()), grandTotal, status,paymentMethod);
				OrderImp orderImp = new OrderImp();
				int orderId = orderImp.addOrderAndGetKey(order);
				
				
				for(CartItem cartItem : cart.getItems().values()) {
					int menuId = cartItem.getMenuId();
					int quantity = cartItem.getQuantity();
					double price = cartItem.getPrice();
					OrderItem orderItem = new OrderItem(orderId,menuId,quantity,price);
					OrderItemImp orderItemImp = new OrderItemImp();
					orderItemImp.addOrderItem(orderItem);
					
					session.removeAttribute("restaurantId");
					session.removeAttribute("cart");
					resp.sendRedirect("paymentSuccess.jsp");
				}
			}
		}
		else {
			RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
			rd.forward(req, resp);
		}
	}
}
