<%@ page import="java.util.List" %>
<%@ page import="repository.MessageRepository" %>
<%@ page import="dao.Message" %>
<%@ page import="java.util.List" %>
<%@ page import="dao.Book" %>
<%-- <%@ page import="dao.User" %> --%>
<%@ page import="dao.admin" %>
<%@ page import="dao.Product" %>
<%@ page import="dao.Garden" %> 
<%@ page import="dao.Cooking" %> 



<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg'
        width='40' height='40' viewBox='0 0 48 48' fill='none'%3E%3Ccircle cx='24' cy='24' r='20' 
        fill='%2322C55E'/%3E%3Ccircle cx='16' cy='20' r='4' fill='white'/%3E%3Ccircle cx='24' cy='32' r='4' 
        fill='white'/%3E%3Ccircle cx='32' cy='20' r='4' fill='white'/%3E%3Cpath d='M16 20L24 32L32 20' 
        stroke='white' stroke-width='2'/%3E%3C/svg%3E">
  <title>ShareSphere Admin Dashboard</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
  <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Myanmar&display=swap" rel="stylesheet">
  <link rel="icon" type="image/png" sizes="32x32" href="https://burmese-agriculture.vercel.app/logo.png">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
  <style>
    .hidden { display: none; }
    table { width: 100%; border-collapse: collapse; }
    th, td { padding: 10px; border: 1px solid #ccc; }
    td{ text-align: center;}
    img { width: 60px; height: auto; }
    button { padding: 8px 14px; border: none; background: #007bff; color: white; border-radius: 4px; cursor: pointer; }
    button.edit { background: #28a745; }
    button.delete { background: #dc3545; }
    button.delete a{text-decoration:none;color:white;}
    button.edit:hover { background: #0c8137; transform: scale(1.03); }
    button.delete:hover { background: #7c0f1a; transform: scale(1.03); }
    body, table {
    font-family: "Noto Sans Myanmar", "Myanmar Text", sans-serif;
}
    
  </style>
</head>
<body style="font-family:time new roman;">    
    <aside>
	    <h2>
	        <svg width="40" height="40" viewBox="0 0 48 48" fill="none">
	            <circle cx="24" cy="24" r="20" fill="#22C55E"/>
	            <circle cx="16" cy="20" r="4" fill="white"/>
	            <circle cx="24" cy="32" r="4" fill="white"/>
	            <circle cx="32" cy="20" r="4" fill="white"/>
	            <path d="M16 20L24 32L32 20" stroke="white" stroke-width="2"/>
	        </svg> 
	        ShareSphere
	    </h2>
	
	    <!-- Internal dashboard (handled by JS, no servlet call) -->
	    <a href="#" class="Dashboard active" data-section="dashboard">
	        <i class="fas fa-chart-line"></i> Dashboard
	    </a>
	
	    <!-- External servlets (real navigation) -->
	    <a href="<%=request.getContextPath()%>/BookServlet"><i class="fas fa-book"></i> Books</a>
	    <a href="<%=request.getContextPath()%>/ProductServlet"><i class="fas fa-lightbulb"></i> Domestic Products</a>
	    <a href="<%=request.getContextPath()%>/GardenServlet"><i class="fas fa-seedling"></i> Gardening</a>
	    <a href="<%=request.getContextPath()%>/CookingServlet"><i class="fas fa-utensils"></i> Cooking</a>
	    <a href="<%=request.getContextPath()%>/ContactServlet"><i class="fas fa-envelope"></i> Contact</a>
	    <a href="<%=request.getContextPath()%>/FeedbackServlet"><i class="fas fa-comments"></i> Feedback</a>
	    <a href="<%=request.getContextPath()%>/UserServlet"><i class="fas fa-users"></i> Users</a>
	    <a href="<%=request.getContextPath()%>/AdminServlet"><i class="fas fa-user-shield"></i> Admins</a>
	    <a href="<%=request.getContextPath()%>/SettingServlet"><i class="fas fa-cog"></i> Settings</a>
	</aside>

    <div class="main" id="dashboard-container">
        <header>
            <div class="logo">Admin Dashboard</div>
            <div class="profile-container">
			    <% 
			        // Get the logged-in admin from session
			        dao.admin loggedAdmin = (dao.admin) session.getAttribute("admin");
			        String adminName = "Admin"; // default
			        String profileImg = "../images/profile.webp"; // default image
			
			        if (loggedAdmin != null) {
			            if (loggedAdmin.getUsername() != null && !loggedAdmin.getUsername().isEmpty()) {
			                adminName = loggedAdmin.getUsername();
			            }
			            if (loggedAdmin.getProfileImage() != null && !loggedAdmin.getProfileImage().isEmpty()) {
			                profileImg = loggedAdmin.getProfileImage(); // use stored image path
			            }
			        }
			    %>
			
			    <span id="adminName"><%= adminName %></span>
			    <img id="adminProfileImg" src="<%= profileImg %>" alt="Profile<%= profileImg %>">
			</div>
        </header>

        <main id="mainContent">
            <!-- Dashboard Section -->
            <section id="dashboard" class="section active">
			    <div class="dashboard">
			        <div class="card">
			            <i class="fas fa-book"></i>
			            <h3>Total Books</h3>
			            <div class="count" id="count-books">
			                <%= request.getAttribute("bookCount") != null ? request.getAttribute("bookCount") : 0 %>
			            </div>
			        </div>
			
			        <div class="card">
			            <i class="fas fa-lightbulb"></i>
			            <h3>Total Domestic Posts</h3>
			            <div class="count" id="count-posts">
			                <%= request.getAttribute("productCount") != null ? request.getAttribute("productCount") : 0 %>
			            </div>
			        </div>
			
			        <div class="card">
			            <i class="fas fa-seedling"></i>
			            <h3>Total Gardening Posts</h3>
			            <div class="count" id="count-planting">
			                <%= request.getAttribute("gardenCount") != null ? request.getAttribute("gardenCount") : 0 %>
			            </div>
			        </div>
			
			        <div class="card">
			            <i class="fas fa-utensils"></i>
			            <h3>Total Cooking Posts</h3>
			            <div class="count" id="count-cooking">
			                <%= request.getAttribute("cookingCount") != null ? request.getAttribute("cookingCount") : 0 %>
			            </div>
			        </div>
			
			        <div class="card">
					    <i class="fas fa-users"></i>
					    <h3>Total Users</h3>
					    <div class="count" id="count-users">
					        <%= request.getAttribute("usersCount") != null ? request.getAttribute("usersCount") : 0 %>
					    </div>
					</div>
			
			        <div class="card">
			            <i class="fas fa-user-shield"></i>
			            <h3>Total Admins</h3>
			            <div class="count" id="count-admins">
			                <%= request.getAttribute("adminsCount") != null ? request.getAttribute("adminsCount") : 0 %>
			            </div>
			        </div>
			    </div>
			</section>
        </main>
    </div>

    <script src=""></script>

</body>
</html>

