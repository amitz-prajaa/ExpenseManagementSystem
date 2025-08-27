<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.List,com.amit.entity.User,com.amit.entity.Expense,com.amit.dao.ExpenseDao,com.amit.db.HibernateUtil , jakarta.servlet.http.HttpSession"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Expenses</title>
<%@ include file="component/url.jsp" %>

<style type="text/css">
	.card{
		box-shadow: 0 0 6px 0 rgba(0,0,0,0.3);
	}
</style>
</head>
<body>

<%
   // HttpSession session = request.getSession(false);  // false → don’t create new session if it doesn’t exist
    if (session == null || session.getAttribute("loginUser") == null) {
        response.sendRedirect("login.jsp");   // redirect to login page
        return;   // stop further execution
    }
%>


<%@ include file="component/navbar.jsp" %>

<div class="container">
	<div class="row"> 
		<div class="col-md-8 offset-md-2">
			<div class="card">
				<div class="card-header text-center">
					<p class="fs-3">All Expenses</p>
					<%  String msg = (String) session.getAttribute("msg");
					    if (msg != null) {   %>
					    
					 <p class="text-center text-danger fs-4"><%= msg %></p>
					
					<%   // remove after displaying
					        session.removeAttribute("msg");
					    }  %>
					
					
				</div>
				
				<div class="card-body">
					<table class="table">
					  <thead>
					    <tr>
					      <th scope="col">Title</th>
					      <th scope="col">Description</th>
					      <th scope="col">Price</th>
					      <th scope="col">Date</th>
					      <th scope="col">Time</th>
					      <th scope="col">Action</th>
					    </tr>
					  </thead>
					  <tbody>
					  	<%
					  		User u = (User) session.getAttribute("loginUser");
					  		if (u != null) {
					  			ExpenseDao dao = new ExpenseDao(HibernateUtil.getSF());
					  			List<Expense> list = dao.getAllExpense(u);
					  			for (Expense ex : list) {
					  	%>
					  	<tr>
					      <td><%= ex.getTitle() %></td>
					      <td><%= ex.getDescription() %></td>
					      <td><%= ex.getPrice() %></td>
					      <td><%= ex.getDate() %></td>
					      <td><%= ex.getTime() %></td>
					      <td>
					      	<a href="editExpense.jsp?id=<%=ex.getId() %>" class="btn btn-sm btn-primary">Edit</a>
					      	<a href="deleteExpense?id=<%=ex.getId() %>" class="btn btn-sm btn-danger">Delete</a>
					      </td>
					    </tr>
					    <%
					  			} // end for
					  		} else {
					    %>
					    	<tr>
					    		<td colspan="6" class="text-center text-danger">Please login to view expenses.</td>
					    	</tr>
					    <% } %>
					  </tbody>
					</table>
				</div>
			</div>
		</div>
	</div>
</div>
</body>
</html>
