package com.amit.servlet;

import java.io.IOException;

import com.amit.dao.ExpenseDao;
import com.amit.db.HibernateUtil;
import com.amit.entity.Expense;
import com.amit.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class UpdateExpenseServlet extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int id = Integer.parseInt(req.getParameter("id"));
		String title = req.getParameter("title");
		String date = req.getParameter("date");
		String time = req.getParameter("time");
		String description = req.getParameter("description");
		String price = req.getParameter("price");
		
		HttpSession session = req.getSession();
		User u = (User)session.getAttribute("loginUser");
		
		Expense e = new Expense(title , date , time , description , price , u);
		
		e.setId(id);
		
		ExpenseDao dao = new ExpenseDao(HibernateUtil.getSF());
		
		boolean f = dao.updateExpense(e);
		if(f) {
			
		//  System.out.println("Successfull");
			session.setAttribute("msg", "Updated Successfull");
			resp.sendRedirect("ViewExpense.jsp");
			
		}
		else {
		//  System.out.println("Failed");
			session.setAttribute("msg", "Failed to Update");
			resp.sendRedirect("editExpense.jsp");
		}
		
	}

}
