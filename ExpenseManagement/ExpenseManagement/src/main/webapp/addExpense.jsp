<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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

<%@include file="component/navbar.jsp" %>

<div class="container">
	<div class="row">
		<div class="col-md-4 offset-md-4 ">
		
			<div class="card">
				<div class="card-header text-center ">
				
					<p class="fs-3 "> Add Expense </p>
					
					<%  String msg = (String) session.getAttribute("msg");
					    if (msg != null) {   %>
					    
					 <p class="text-center text-danger fs-4"><%= msg %></p>
					
					<%   // remove after displaying
					        session.removeAttribute("msg");
					    }  %>
					
					
				</div>
				
				<div class="card-body">
					<form action="add_expense" method="post">
					
						<div class="mb-3">
							<label>Title</label>
							<input type="text" name="title" class="form-control" required>
						</div>
						
						<div class="mb-3">
							<label>Date</label>
							<input type="date" name="date" class="form-control" required>
						</div>
						
						<div class="mb-3">
							<label>Time</label>
							<input type="time" name="time" class="form-control" required>
						</div>
						
						<div class="mb-3">
							<label>Description</label>
							<input type="text" name="description" class="form-control" required>
						</div>
						
						
						<div class="mb-3">
							<label>Price</label>
							<input type="text" name="price" class="form-control" required>
						</div>
						
						<button class="btn btn-success col-md-12"> Add</button>

					</form>
					
					
				</div>
			
			</div>
			
		</div>
	</div>
</div>


</body>
</html>