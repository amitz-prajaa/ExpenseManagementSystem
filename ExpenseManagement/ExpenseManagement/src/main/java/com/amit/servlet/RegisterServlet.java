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


public class RegisterServlet extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String fullname = req.getParameter("fullname");
		String email = req.getParameter("email");
		String pass1 = req.getParameter("pass1");
		String pass2 = req.getParameter("pass2");
		
		User u = new User(fullname , email , pass1 , pass2);
		
		System.out.println(u);
		
		UserDao dao = new UserDao(HibernateUtil.getSF());
		boolean f = dao.saveUser(u);
		
		HttpSession hs = req.getSession();
		
		if(f) {
			
//			System.out.println("Successfull");
//			hs.setAttribute("msg", "Successfull");
			resp.sendRedirect("login.jsp");
			
		}
		else {
//			System.out.println("Failed");
			hs.setAttribute("msg", "Failed to Register");
			resp.sendRedirect("register.jsp");
		}
	}

}
