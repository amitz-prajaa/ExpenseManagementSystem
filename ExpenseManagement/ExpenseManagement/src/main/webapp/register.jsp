
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<%@ include file="component/url.jsp" %>

<style type="text/css">
	.card-sh{
		box-shadow: 0 0 6px 0 rgba(0,0,0,0.3);
	}
</style>

</head>
<body>

<%@include file="component/navbar.jsp" %>



<div class="container p-5">

	<div class="row" >
		<div class="col-md-6 offset-md-3">
		
			<div class="card card-sh">
				<div class="card-header" >
					<p class="text-center fs-3"> Register Page</p>
					<%  String msg = (String) session.getAttribute("msg");
					    if (msg != null) {   %>
					    
					 <p class="text-center text-danger fs-4"><%= msg %></p>
					
					<%   // remove after displaying
					        session.removeAttribute("msg");
					    }  %>
					
					
				</div>	
				
				<div class="card-body" >
					
					<form action="signup" method="post" >
						<div class="m-3">
							<label>Enter Full Name </label>
							<input type="text"  name="fullname" class="form-control" required />
						</div>
						
						<div class="m-3">
							<label>Enter E-mail </label>
							<input type="email"  name="email" class="form-control" required/>		
						</div>
						
						<div class="m-3">
							<label>Create Password </label>
							<input type="password"  name="pass1" class="form-control" required/>
						
						</div>
						
						<div class="m-3">
							<label>Confirm Password </label>
							<input type="password"  name="pass2" class="form-control" required/>
						
						</div>
						<button class="btn btn-success col-md-12">Register</button>
					</form>
					
				</div>
			
			</div>
		</div>
	
	</div>


</div>



</body>
</html>