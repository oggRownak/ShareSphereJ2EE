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
  <title>Admin Login</title>
  <link rel="stylesheet" href="<%= request.getContextPath() %>/css/login.css">
</head>
<body>
  <div class="container">
    <!-- Send form data to AdminLoginServlet -->
    <form action="adminLoginServlet" method="post">
    	 <svg width="40" height="40" viewBox="0 0 48 48" fill="none" style="margin-left:135px;">
	          <circle cx="24" cy="24" r="20" fill="#22C55E"/>
	          <circle cx="16" cy="20" r="4" fill="white"/>
	          <circle cx="24" cy="32" r="4" fill="white"/>
	          <circle cx="32" cy="20" r="4" fill="white"/>
	          <path d="M16 20L24 32L32 20" stroke="white" stroke-width="2"/>
	      </svg>
	      <h2>Admin Login</h2>
	      <input type="text" name="adminUsername" placeholder="Admin Username" required />
	      <input type="password" name="adminPassword" placeholder="Admin Password" required />
	      <button type="submit">Login</button>
	      <div class="toggle">Not Admin? <a href="<%= request.getContextPath() %>/login.jsp">User Login</a></div>
    </form>

    <!-- Error message from servlet (if any) -->
    <%
        String error = (String) request.getAttribute("errorMessage");
        if (error != null) {
            out.println("<p style='color:red; text-align:center;'>" + error + "</p>");
        }
    %>
  </div>
</body>
</html>
