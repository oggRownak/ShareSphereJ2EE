<%@ page import="dao.admin" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Settings</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
<style>
/* Reset & font */
* { margin: 0; padding: 0; box-sizing: border-box; }
body {
    font-family: "Time New Roman;
    background: #f0f2f5;
    color: #1F2937;
}

/* Main container */
.main {
    width: 100%;
    border-radius: 12px;
   
}

/* Header */
header {
    width: 100%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    color:black;
    padding: 15px 25px;
    border-radius: 12px 12px 0 0;
    color: white;
    box-shadow: 0 4px 8px rgba(0,0,0,0.55);
}

header .logo {
    font-size: 26px;
    font-weight: bold;
    color:black;
}
header span{
font-size:24px;
font-weight:bold;
}


header .profile-container {
    display: flex;
    color:black;
    align-items: center;
    gap: 15px;
    background: rgba(255,255,255,0.2);
    padding: 6px 12px;
    border-radius: 50px;
    box-shadow: 0 4px 8px rgba(0,0,0,0.55);
}

header .profile-container img {
    width: 50px;
    height: 50px;
    border-radius: 50%;
    object-fit: cover;
    border: 2px solid #fff;
}

/* Sections */
.section{
 padding: 0 50px 0 50px;
}
.section h2 {
	padding:30px 50px 0 50px;
    font-size: 24px;
    font-weight: 600;
    margin-bottom: 25px;
    text-align: center;
    color: #1F2937;
}

/* Settings layout */
.setting {
    display: flex;
    gap: 30px;
    flex-wrap: wrap;
}

/* Sidebar */
.setting-sidebar {
    flex: 0 0 250px;
    background: #fff;
    padding: 40px 20px;
    border-radius: 12px;
    text-align: center;
    box-shadow: 0 4px 12px rgba(0,0,0,0.55);
}

.setting-sidebar .avatar {
    width: 80px;
    height: 80px;
    margin: 0 auto 15px;
    background-color: #22C55E;
    color: #fff;
    border-radius: 50%;
    font-size: 28px;
    display: flex;
    justify-content: center;
    align-items: center;
    font-weight: bold;
}

.setting-sidebar .name {
    font-weight: 600;
    margin-bottom: 20px;
    font-size: 18px;
}

.setting-sidebar a {
    display: flex;
    align-items: center;
    justify-content: left;
    gap: 8px;
    text-decoration: none;
    color: #1F2937;
    margin: 12px 0;
    padding: 8px 10px;
    border-radius: 8px;
    transition: 0.2s;
}

.setting-sidebar a:hover {
    background-color: #22C55E;
    color: #fff;
}

/* Main content */
.main-content {
    flex: 1;
    background: #fff;
    padding: 30px 25px;
    border-radius: 12px;
    box-shadow: 0 4px 14px rgba(0,0,0,0.55);
}

/* Forms */
form label {
    display: block;
    margin-top: 12px;
    font-weight: 500;
}

form input {
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 15px;
}

form button {
    margin-top: 20px;
    padding: 10px 18px;
    background-color: #22C55E;
    border: none;
    border-radius: 6px;
    color: #fff;
    font-size: 16px;
    cursor: pointer;
    transition: 0.2s;
}

form button:hover {
    background-color: #16a34a;
    transform: scale(1.03);
}

/* Back button */
.back-btn {
    display: inline-block;
     padding: 0 50px 0 50px;
    margin-top: 25px;
    text-decoration: none;
}

.back-btn button {
    padding: 10px 20px;
    border-radius: 8px;
    border: none;
    background-color: #22C55E;
    color: white;
    cursor: pointer;
    font-size: 16px;
}

.back-btn button:hover {
    background-color: #16a34a;
    transform: scale(1.03);
}
</style>
</head>
<body>

<div class="main">
    <header>
        <div class="logo">Admin Dashboard</div>
        <%
            admin loggedAdmin = (admin) session.getAttribute("admin");
            String adminName = "Admin";
            String profileImg = "images/profile.webp";

            if (loggedAdmin != null) {
                if (loggedAdmin.getUsername() != null && !loggedAdmin.getUsername().isEmpty()) {
                    adminName = loggedAdmin.getUsername();
                }
                if (loggedAdmin.getProfileImage() != null && !loggedAdmin.getProfileImage().isEmpty()) {
                    profileImg = loggedAdmin.getProfileImage();
                }
            }
        %>
        <div class="profile-container">
            <img src="<%= request.getContextPath() + "/" + profileImg %>" alt="Profile of <%= adminName %>">
            <span><%= adminName %></span>
        </div>
    </header>

	<%-- Display success/error messages --%>
		<%
		    String success = (String) session.getAttribute("successMessage");
		    String error = (String) session.getAttribute("errorMessage");
		    if(success != null){ %>
		        <script>alert("<%= success %>");</script>
		<% session.removeAttribute("successMessage"); } %>
		
		<% if(error != null){ %>
		    <script>alert("<%= error %>");</script>
		<% session.removeAttribute("errorMessage"); } %>

	
	
    <section id="settings" class="section">
        <h2>Account Settings</h2>
        <div class="setting">
            <div class="setting-sidebar">
			    <div class="avatar">
			        <% if (loggedAdmin != null && loggedAdmin.getProfileImage() != null && !loggedAdmin.getProfileImage().isEmpty()) { %>
			            <img style="width:100px;height:100px;border-radius:50%;" src="<%= request.getContextPath() + "/" + loggedAdmin.getProfileImage() %>" alt="Profile Image">
			        <% } else { %>
			            <span><%= adminName.length() >= 2 ? adminName.substring(0,2).toUpperCase() : adminName %></span>
			        <% } %>
			    </div>
			    <div class="name"><%= adminName %></div>
			    <a href="#" onclick="toggleAddAdmin()"><i class="fas fa-user-plus"></i> Add New Admin</a>
			    <a href="<%=request.getContextPath()%>/LogoutServlet"><i class="fas fa-sign-out-alt"></i> Logout</a>
			</div>

            <div class="main-content">
                <div id="profileSection">
                    <h2>Profile</h2>
                    <form method="post" action="<%=request.getContextPath()%>/UpdateAdminServlet" enctype="multipart/form-data">
                        <label>Select Image:</label>
                        <input type="file" name="adminImage" />
                        <label>Change Name:</label>
                        <input type="text" name="adminUsername" value="<%= adminName %>" required/>
                        <label>Change Password:</label>
                        <input type="password" name="adminPassword" placeholder="Enter Password"/>
                        <button type="submit">Update</button>
                    </form>
                </div>

                <div id="addAdminSection" style="display:none;">
                    <h2>Add New Admin</h2>
                    <form method="post" action="<%=request.getContextPath()%>/AddAdminServlet">
                        <label>Username:</label>
                        <input type="text" name="newAdminUsername" placeholder="Enter username" required/>
                        <label>Email:</label>
                        <input type="email" name="newAdminEmail" placeholder="Enter email" required/>
                        <label>Password:</label>
                        <input type="password" name="newAdminPassword" placeholder="Enter password" required/>
                        <button type="submit">Add Admin</button>
                    </form>
                </div>
            </div>
        </div>
    </section>

    <div class="back-btn">
      <a href="<%=request.getContextPath()%>/AdminDashboardServlet">
        <button>Back to Dashboard</button>
      </a>
    </div>
</div>

<script>
function toggleAddAdmin() {
    var profile = document.getElementById('profileSection');
    var addAdmin = document.getElementById('addAdminSection');
    profile.style.display = profile.style.display === 'none' ? 'block' : 'none';
    addAdmin.style.display = addAdmin.style.display === 'none' ? 'block' : 'none';
}
</script>

</body>
</html>
