<%@ page import="java.util.List" %>
<%@ page import="repository.MessageRepository" %>
<%@ page import="dao.Message" %>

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
  <link rel="icon" type="image/png" sizes="32x32" href="https://burmese-agriculture.vercel.app/logo.png">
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
  </style>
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
#mainContent {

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

    <div class="main" id="dashboard-container" >
        <header>
		        <div class="logo">Admin Dashboard</div>
		        <div class="profile-container">
		            <% 
		                dao.admin loggedAdmin = (dao.admin) session.getAttribute("admin");
		                String adminName = "Admin";
		                String profileImg = "../images/profile.webp";
		
		                if (loggedAdmin != null) {
		                    if (loggedAdmin.getUsername() != null && !loggedAdmin.getUsername().isEmpty()) {
		                        adminName = loggedAdmin.getUsername();
		                    }
		                    if (loggedAdmin.getProfileImage() != null && !loggedAdmin.getProfileImage().isEmpty()) {
		                        profileImg = loggedAdmin.getProfileImage();
		                    }
		                }
		            %>
		            <span id="adminName"><%= adminName %></span>
		            <img id="adminProfileImg" src="<%= profileImg %>" alt="profile">
		        </div>
		    </header>

        <main id="mainContent">
            <section id="contact" class="section">
			    <h2>Contact Messages</h2>
			    <table id="messageTable">
			        <thead>
			            <tr>
			                <th>No</th>
			                <th>Name</th>
			                <th>Email</th>
			                <th>Subject</th>
			                <th>Message</th>
			                <th>Date</th>
			                <th>Action</th>
			            </tr>
			        </thead>
			        <tbody>
			           <%
			            	List<Message> messages = MessageRepository.getAllMessages();
			                    int count = 1;
			                    for (Message msg : messages) {
			            %>
			            <tr>
			                <td><%= count++ %></td>
			                <td><%= msg.getName() %></td>
			                <td><%= msg.getEmail() %></td>
			                <td><%= msg.getSubject() %></td>
			                <td><%= msg.getMessage() %></td>
			                <td><%= msg.getCreatedAt() %></td>
			                
			                <td>
			                    <button class="delete"><a  href="<%=request.getContextPath()%>/AdminDeleteMessageServlet?id=<%=msg.getId()%>"
			                       onclick="return confirm('Are you sure you want to delete this message?')">Delete</a></button>
			                </td>
			            </tr>
			            <%
			                }
			            %>
			        </tbody>
			    </table>
			</section>
			<div style="margin:20px;">
      <button class="back-btn" style="margin-top: 20px; background-color:#22C55E;">
        <a style="text-decoration:none; color:white;" href="<%=request.getContextPath()%>/AdminDashboardServlet">Back</a>
      </button>
        </main>
    </div>

    <script src="../js/admin-dashboard.js"></script>
    <script src="../js/admin-book.js"></script>
    <script src="../js/admin-business.js"></script>
    <script src="../js/admin-plant.js"></script>
    <script src="../js/admin-cooking.js"></script>

</body>
</html>

