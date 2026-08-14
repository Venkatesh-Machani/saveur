package com.food.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.mindrot.jbcrypt.BCrypt;

import com.food.DaoImp.UserImp;
import com.food.model.User;

@WebServlet("/signup")
public class SignUpServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
			String name = req.getParameter("username");
			String email = req.getParameter("email");
			String password = req.getParameter("password");
			String role = req.getParameter("role");
			String address = req.getParameter("address");
			
			String hashpw = BCrypt.hashpw(password, BCrypt.gensalt());
			
			User user = new User(name, email, hashpw, address, role );
			
			UserImp userImp = new UserImp();
			int i = userImp.addUser(user);
			
			if(i==1) {
				resp.sendRedirect("login.jsp");
			}
			else {
				resp.sendRedirect("signup.jsp");
			}
			
	}
}
