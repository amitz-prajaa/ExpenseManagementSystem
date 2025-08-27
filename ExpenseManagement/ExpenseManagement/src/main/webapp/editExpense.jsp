<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.List,com.amit.entity.User,com.amit.entity.Expense,com.amit.dao.ExpenseDao,com.amit.db.HibernateUtil , jakarta.servlet.http.HttpSession"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@ include file="component/url.jsp" %>

<style type="text/css">
	.card{
		box-shadow: 0 0 6px 0 rgba(0,0,0,0.3);
	}
</style>

</head>
<body class="bg-light">

<%
   // HttpSession session = request.getSession(false);  // false → don’t create new session if it doesn’t exist
    if (session == null || session.getAttribute("loginUser") == null) {
        response.sendRedirect("login.jsp");   // redirect to login page
        return;   // stop further execution
    }
%>

<%
	int id = Integer.parseInt(request.getParameter("id").trim());
	ExpenseDao dao = new ExpenseDao(HibernateUtil.getSF());
	Expense ex = dao.getExpenseById(id);
%>

<%@include file="component/navbar.jsp" %>

<div class="container">
	<div class="row">
		<div class="col-md-4 offset-md-4 ">
		
			<div class="card">
				<div class="card-header text-center ">
				
					<p class="fs-3 "> Edit Expenses </p>
					
					<%  String msg = (String) session.getAttribute("msg");
					    if (msg != null) {   %>
					    
					 <p class="text-center text-danger fs-4"><%= msg %></p>
					
					<%   // remove after displaying
					        session.removeAttribute("msg");
					    }  %>
					
					
				</div>
				
				<div class="card-body">
					<form action="edit_expense" method="post">
					
						<div class="mb-3">
							<label>Title</label>
							<input type="text" name="title" class="form-control" value="<%= ex.getTitle() %>">
						</div>
						
						<div class="mb-3">
							<label>Date</label>
							<input type="date" name="date" class="form-control" value="<%= ex.getDate() %>" >
						</div>
						
						<div class="mb-3">
							<label>Time</label>
							<input type="time" name="time" class="form-control" value="<%= ex.getTime() %>" >
						</div>
						
						<div class="mb-3">
							<label>Description</label>
							<input type="text" name="description" class="form-control" value="<%= ex.getDescription() %>" >
						</div>
						
						
						<div class="mb-3">
							<label>Price</label>
							<input type="text" name="price" class="form-control" value="<%= ex.getPrice() %>" >
						</div>
						
						
						<input type="hidden" name="id" value="<%= ex.getId() %>">
						<button class="btn btn-success col-md-12"> Update</button>

					</form>
					
					
				</div>
			
			</div>
			
		</div>
	</div>
</div>


</body>
</html>