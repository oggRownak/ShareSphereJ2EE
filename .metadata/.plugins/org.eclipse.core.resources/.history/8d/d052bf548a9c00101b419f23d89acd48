<%@ page import="java.util.List" %>
<%@ page import="dao.users" %>
<%@ page import="repository.userRepository" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
  
  <title>Admin Users</title>
  <style>
    /* ------------------- CSS START ------------------- */
@charset "UTF-8";
* { margin: 0; padding: 0; box-sizing: border-box; }

:root {
    --primary-color: #22c55d;
    --secondary-color: #077a31;
    --text-color: #1F2937;
    --bg-color: #F8FAF9;
    --card-bg: #FFFFFF;
}

body {
    font-family: 'Times New Roman', Times, serif;
    background: #f0f2f5;
    height: 100vh;
    overflow: hidden;
}

/* Main layout */
.main {
    display: flex;
    flex-direction: column;
    height: 100vh;
}
header {
    position: sticky;
    top: 0;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px 40px;
    background: white;
    box-shadow: 0 4px 8px rgba(0,0,0,0.05);
    z-index: 100;
}
header .logo {
    font-weight: bold;
    color: var(--text-color);
    font-size: 24px;
}
header .profile-container {
    display: flex;
    align-items: center;
    gap: 12px;
}
header .profile-container span {
    font-size: 18px;
    font-weight: 600;
    color: var(--text-color);
}
header .profile-container img {
    width: 44px;
    height: 44px;
    border-radius: 50%;
    object-fit: cover;
    cursor: pointer;
}

/* Content area */
.mainContent {
    flex: 1;
    overflow-y: auto;
    padding: 30px 2rem;
    background: var(--bg-color);
}

/* Section */
.section {
    max-width: 1300px;
    margin: 0 auto;
    animation: fadeIn 0.5s ease;
}
.section h2 {
    font-size: 2rem;
    text-align: center;
    margin-bottom: 1rem;
    color: var(--text-color);
}
.section h3 {
    font-size: 1.2rem;
    text-align: center;
    margin-bottom: 20px;
    color: var(--text-color);
}

/* Table */
table {
    width: 100%;
    border-collapse: collapse;
    background: var(--card-bg);
    border-radius: 8px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    overflow: hidden;
    animation: fadeSlideUp 0.8s ease;
}
th, td {
    padding: 12px 15px;
    text-align: center;
    border-bottom: 1px solid #eee;
}
th {
    background-color: #007bff;
    color: white;
}
tr:hover {
    background-color: #f5faff;
}
td img {
    width: 50px;
    height: 50px;
    border-radius: 50%;
    object-fit: cover;
}

/* Buttons */
button {
    padding: 6px 12px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    color: white;
    font-size: 14px;
    margin: 2px;
}
.edit {
    background: #28a745;
}
.delete {
    background: #dc3545;
}
.edit:hover {
    background: #0c8137;
    transform: scale(1.05);
}
.delete:hover {
    background: #7c0f1a;
    transform: scale(1.05);
}
.delete i {
    margin-right: 5px;
}

/* Animations */
@keyframes fadeIn {
    from { opacity: 0; transform: scale(0.95); }
    to { opacity: 1; transform: scale(1); }
}
@keyframes fadeSlideUp {
    from { opacity: 0; transform: translateY(40px); }
    to { opacity: 1; transform: translateY(0); }
}
.count-text {
  margin-bottom: 10px;
  align-items: start;
  padding: 15px 25px;
  background-color: #fff;   /* red shade */
  color: #fff;
  border-radius: 12px;
  display: flex;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.338);
  width: fit-content;
  text-align: center;
}

.count-text h2 {
  font-size: 20px;
  font-weight: 600;
  margin: 0;
  letter-spacing: 0.5px;
}
back-btn {
  position: absolute;
  top: 20px;
  left: 20px;
  font-size: 18px;
  color: #1f2937;
  text-decoration: none;
  font-weight: 500;
}
.back-btn:hover {
  color: #2563eb;
  transform: scale(1.05);
}

/* ------------------- CSS END ------------------- */

  </style>
</head>
<body>
<div class="main">
    <header>
        <div class="logo">Admin Dashboard</div>
        <div class="profile-container">
            <% 
                dao.admin loggedAdmin = (dao.admin) session.getAttribute("admin");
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
            <span><%= adminName %></span>
            <img src="<%= request.getContextPath() + "/" + profileImg %>" alt="profile">
        </div>
    </header>

    <main class="mainContent">
        <section class="section">
            <h2>User Management</h2>
            <%
                userRepository repo = new userRepository();
                List<users> allUsers = repo.getAllUsers();
                int totalUsers = allUsers.size();
            %>
            <div class="count-text" style="margin-left:20px;">
			    <h2>Total Users: 
			        <span id="totalUsersCount">
			            <%= (allUsers != null ? allUsers.size() : 0) %>
			        </span>
			    </h2>
			</div>


            <table>
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Profile</th>
                        <th>Username</th>
                        <th>Email</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        int count = 1;
                        for (users u : allUsers) {
                            String status = "Active";
                    %>
                    <tr>
                        <td><%= count++ %></td>
                        <td>
                            <% if(u.getProfileImage() != null && !u.getProfileImage().isEmpty()){ %>
                                <img src="<%= request.getContextPath() + "/uploads/" + u.getProfileImage() %>" alt="Profile">
                            <% } else { %>
                                <span><%= u.getUsername().substring(0, Math.min(2,u.getUsername().length())).toUpperCase() %></span>
                            <% } %>
                        </td>
                        <td><%= u.getUsername() %></td>
                        <td><%= u.getEmail() %></td>
                        <td><%= status %></td>
                        <td>
                            <form method="post" action="<%=request.getContextPath()%>/EditUserServlet" style="display:inline;">
                                <input type="hidden" name="userId" value="<%= u.getId() %>">
                                <button class="edit"><i class="fas fa-edit"></i> Edit</button>
                            </form>
                            <form method="post" action="<%=request.getContextPath()%>/DeleteUserServlet" style="display:inline;" onsubmit="return confirm('Are you sure?');">
                                <input type="hidden" name="userId" value="<%= u.getId() %>">
                                <button class="delete"><i class="fas fa-trash"></i> Delete</button>
                            </form>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </section>
        <div style="margin:20px;">
      <button class="back-btn" style="margin-top: 20px; background-color:#22C55E;">
        <a style="text-decoration:none; color:white;" href="<%=request.getContextPath()%>/AdminDashboardServlet">Back</a>
      </button>
    </div>
    </main>
</div>

</body>
</html>
