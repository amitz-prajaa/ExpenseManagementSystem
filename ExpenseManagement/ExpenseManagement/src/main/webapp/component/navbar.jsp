
<%@ page import="com.amit.entity.User" %>

<nav class="navbar navbar-expand-lg navbar-dark bg-success">
  <div class="container-fluid">
    <a class="navbar-brand" href="index.jsp"> 
        <i class="fa-solid fa-wallet"></i> Expense Tracker
    </a>
    
    <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        
        <%
            User loggedUser = (User) session.getAttribute("loginUser");
            if (loggedUser != null) {
        %>
        <li class="nav-item">
                <a class="nav-link active" href="addExpense.jsp"> 
                  <i class="fa-solid fa-plus"></i>  Add Expense
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link active" href="ViewExpense.jsp" tabindex="-1"> 
                   <i class="fa-solid fa-table-list"></i>  View Expense
                </a> 
            </li>
         <%
            } 
        %>
        
    </ul>
    
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav ms-auto mb-2 mb-lg-0">

        <%
             loggedUser = (User) session.getAttribute("loginUser");
            if (loggedUser != null) {
        %>
            <li class="nav-item">
                <a class="nav-link active" href="#">
                    <i class="fa-solid fa-circle-user"></i>
                    <%= loggedUser.getFullname() %>
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link active" href="logout"> 
                    <i class="fa-solid fa-right-to-bracket"></i> Logout
                </a>
            </li>
        <%
            } else {
        %>
            <li class="nav-item">
                <a class="nav-link active" href="register.jsp"> 
                   <i class="fa-solid fa-user-plus"></i> Register
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link active" href="login.jsp" tabindex="-1"> 
                    <i class="fa-solid fa-right-to-bracket"></i> Login
                </a>
            </li>
        <%
            }
        %>
      </ul>
    </div>
  </div>
</nav>
