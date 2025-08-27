 package com.amit.servlet;

import java.io.IOException;

import com.amit.dao.ExpenseDao;
import com.amit.db.HibernateUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class DeleteExpenseServlet extends HttpServlet {
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		int id = Integer.parseInt(req.getParameter("id"));
		
		ExpenseDao dao = new ExpenseDao(HibernateUtil.getSF());
		boolean f = dao.deleteExpense(id);
		
		HttpSession session = req.getSession();
		
		if(f) {
			
			session.setAttribute("msg", "Delete Successfully");
			resp.sendRedirect("ViewExpense.jsp");
		}
		else {
			
			session.setAttribute("msg", "Failed to Delete");
			resp.sendRedirect("ViewExpense.jsp");
		}
		
	}
	

}
