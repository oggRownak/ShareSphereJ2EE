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
  <title>User Signup</title>
  <link rel="stylesheet" href="<%= request.getContextPath() %>/css/login.css">
</head>
<body>
  <div class="container">
    <form action="userSignupServlet" method="post">
    	 <svg width="40" height="40" viewBox="0 0 48 48" fill="none" style="margin-left:135px;">
	          <circle cx="24" cy="24" r="20" fill="#22C55E"/>
	          <circle cx="16" cy="20" r="4" fill="white"/>
	          <circle cx="24" cy="32" r="4" fill="white"/>
	          <circle cx="32" cy="20" r="4" fill="white"/>
	          <path d="M16 20L24 32L32 20" stroke="white" stroke-width="2"/>
	      </svg>
	      <h2>User Sign Up</h2>
	      <input type="text" name="username" placeholder="Username" required />
	      <input type="email" name="email" placeholder="Email" required />
	      <input type="text" name="phone" placeholder="Phone" required />
	      <input type="password" name="password" placeholder="Password" required />
	      <input type="password" name="confirmPassword" placeholder="Confirm Password" required />
	      <button type="submit">Sign Up</button>
	      <div class="toggle">Already have an account? <a href="login.jsp">Login</a></div>
    </form>

    <!-- Show error/success message -->
    <% String errorMessage = (String) request.getAttribute("errorMessage");
   if (errorMessage != null) { %>
   <div style="color: red; margin-top:20px;"><%= errorMessage %></div>
	<% } %>
	
	<% if (request.getParameter("success") != null) { %>
	   <div style="color: green; font-weight: bold;">✅ Signup successful! Please log in.</div>
	<% } %>

  </div>
</body>
</html>
