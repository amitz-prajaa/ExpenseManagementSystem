package com.amit.servlet;

import java.io.IOException;

import com.amit.dao.UserDao;
import com.amit.db.HibernateUtil;
import com.amit.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class LoginServlet extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String fullname = req.getParameter("fullname");
		String email = req.getParameter("email");
		String pass1 = req.getParameter("pass1");
		
		UserDao dao = new UserDao(HibernateUtil.getSF());
		User u = dao.login(email, pass1);
		
		HttpSession session = req.getSession();
		System.out.println(u);
		
		if(u==null) {
			session.setAttribute("msg", "Invalid Email or Password");
			resp.sendRedirect("login.jsp");
			
		}
		else {
			session.setAttribute("loginUser", u);
			resp.sendRedirect("home.jsp");
			
		}
		
	}

}
