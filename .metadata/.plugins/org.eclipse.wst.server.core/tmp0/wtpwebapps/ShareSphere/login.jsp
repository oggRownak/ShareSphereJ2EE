<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg'
        width='40' height='40' viewBox='0 0 48 48' fill='none'%3E%3Ccircle cx='24' cy='24' r='20' 
        fill='%2322C55E'/%3E%3Ccircle cx='16' cy='20' r='4' fill='white'/%3E%3Ccircle cx='24' cy='32' r='4' 
        fill='white'/%3E%3Ccircle cx='32' cy='20' r='4' fill='white'/%3E%3Cpath d='M16 20L24 32L32 20' 
        stroke='white' stroke-width='2'/%3E%3C/svg%3E">
  <title>Login & Signup</title>
  <link rel="stylesheet" href="<%= request.getContextPath() %>/css/login.css">
</head>
<body>
  <div class="container">
	
    <!-- USER LOGIN -->
    <form action="<%= request.getContextPath() %>/userLoginServlet" method="post">
      <svg width="40" height="40" viewBox="0 0 48 48" fill="none" style="margin-left:135px;">
          <circle cx="24" cy="24" r="20" fill="#22C55E"/>
          <circle cx="16" cy="20" r="4" fill="white"/>
          <circle cx="24" cy="32" r="4" fill="white"/>
          <circle cx="32" cy="20" r="4" fill="white"/>
          <path d="M16 20L24 32L32 20" stroke="white" stroke-width="2"/>
      </svg>
      <h2>User Login</h2>
      <input type="text" name="loginUsername" placeholder="Username or Email" required />
      <input type="password" name="loginPassword" placeholder="Password" required />
      <button type="submit">Login</button>
      <div class="toggle">Don’t have an account? <a href="signup.jsp">Sign up</a></div>
      <div class="admin-toggle">Admin? Login as <a href="adminlogin.jsp">Admin</a></div>
    </form>

    <!-- Show error message if present -->
    <%
      String error = (String) request.getAttribute("error");
      if (error != null) {
    %>
      <p style="color:red;text-align:center;"><%= error %></p>
    <% } %>

  </div>
</body>
</html>
