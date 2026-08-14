package com.food.servlets;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.food.DaoImp.OrderImp;
import com.food.model.Order;
import com.food.model.User;
import com.mysql.cj.Session;



@WebServlet("/myOrders")
public class MyOrdersServlet extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			HttpSession session = req.getSession();
			User user = (User) session.getAttribute("user");
			int userId = user.getUserId();
			OrderImp orderImp = new  OrderImp();
			List<Order> allOrdersOfUser = orderImp.getAllOrdersOfUser(userId); 
			req.setAttribute("allOrdersOfUser", allOrdersOfUser);
			RequestDispatcher rd = req.getRequestDispatcher("myOrders.jsp");
			rd.forward(req, resp);
			
			session.removeAttribute("user");
	}

}
