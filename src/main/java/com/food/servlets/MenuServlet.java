package com.food.servlets;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.food.DaoImp.MenuImp;
import com.food.model.Menu;

@WebServlet("/Menu")
public class MenuServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int  restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
		MenuImp menuImp = new MenuImp();
		List<Menu> allMenu = menuImp.getMenu(restaurantId);
		req.setAttribute("allMenu", allMenu);
		
		RequestDispatcher rd = req.getRequestDispatcher("menu.jsp");
		rd.forward(req, resp);
	}

}
