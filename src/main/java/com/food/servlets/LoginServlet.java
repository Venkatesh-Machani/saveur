package com.food.servlets;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebListener;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.mindrot.jbcrypt.BCrypt;

import com.food.DaoImp.UserImp;
import com.food.model.User;


@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
	        throws ServletException, IOException {

	    try {
	        String email = req.getParameter("email");
	        String password = req.getParameter("password");

	        HttpSession session = req.getSession();

	        UserImp userImp = new UserImp();
	        User user = userImp.getUserByEmail(email);


	        String dbPassword = user.getPassword();

	        if (BCrypt.checkpw(password, dbPassword)) {
	            session.setAttribute("user", user);
	            resp.sendRedirect("Restaurant");
	        } else {
	            resp.sendRedirect("login.jsp");
	        }

	    } catch (Exception e) {
			System.out.println(e.getMessage());
	        resp.sendRedirect("login.jsp");
	    }
	}
}
