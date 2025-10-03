<%@ page import="java.util.List" %>
<%@ page import="dao.admin" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<title>Admin Management</title>
<style>
/* Reuse the same CSS from your user table */
:root {
    --primary-color: #22c55d;
    --text-color: #1F2937;
    --bg-color: #F8FAF9;
    --card-bg: #FFFFFF;
}
@keyframes fadeSlideUp {
    from { opacity: 0; transform: translateY(40px); }
    to { opacity: 1; transform: translateY(0); }
}

table tbody tr {
    opacity: 0;
    transform: translateY(40px);
    animation: fadeSlideUp 0.6s ease forwards;
}

/* Table fade-in animation */
@keyframes fadeInTable {
    from { opacity: 0; transform: translateY(30px); }
    to { opacity: 1; transform: translateY(0); }
}

table {
    width:100%;
    border-collapse:collapse;
    background:var(--card-bg);
    border-radius:8px;
    box-shadow:0 4px 12px rgba(0,0,0,0.1);
    overflow:hidden;
    
    /* Add animation */
    opacity: 0; /* start hidden */
    transform: translateY(30px);
    animation: fadeInTable 0.8s ease forwards;
}
table tbody tr:nth-child(1) { animation-delay: 0.1s; }
table tbody tr:nth-child(2) { animation-delay: 0.2s; }
table tbody tr:nth-child(3) { animation-delay: 0.3s; }
table tbody tr:nth-child(4) { animation-delay: 0.4s; }
body { font-family: 'Times New Roman', Times, serif; background:#f0f2f5; height:100vh; overflow:hidden; }
.main { display:flex; flex-direction:column; height:100vh; }
header { position:sticky; top:0; display:flex; justify-content:space-between; align-items:center; padding:20px 40px; background:white; box-shadow:0 4px 8px rgba(0,0,0,0.05); z-index:100; }
header .logo { font-weight:bold; color:var(--text-color); font-size:24px; }
header .profile-container { display:flex; align-items:center; gap:12px; }
header .profile-container span { font-size:18px; font-weight:600; color:var(--text-color); }
header .profile-container img { width:44px; height:44px; border-radius:50%; object-fit:cover; }

.mainContent { flex:1; overflow-y:auto; padding:30px 2rem; background:var(--bg-color); }

.section { max-width:1300px; margin:0 auto; animation:fadeIn 0.5s ease; }
.section h2 { font-size:2rem; text-align:center; margin-bottom:1rem; color:var(--text-color); }
.count-text { margin-bottom:15px; padding:15px 25px;  color:white; border-radius:12px; display:flex; width:fit-content; box-shadow:0 4px 10px rgba(0,0,0,0.2); }
.count-text h2 { font-size:20px; font-weight:600; margin:0; }

table { width:100%; border-collapse:collapse; background:var(--card-bg); border-radius:8px; box-shadow:0 4px 12px rgba(0,0,0,0.1); overflow:hidden; }
th, td { padding:12px 15px; text-align:center; border-bottom:1px solid #eee; }
th { background-color:#007bff; color:white; }
tr:hover { background-color:#f5faff; }
td img { width:50px; height:50px; border-radius:50%; object-fit:cover; }

button { padding:6px 12px; border:none; border-radius:6px; cursor:pointer; color:white; font-size:14px; margin:2px; }
.edit { background:#28a745; }
.delete { background:#dc3545; }
.edit:hover { background:#0c8137; transform: scale(1.05); }
.delete:hover { background:#7c0f1a; transform: scale(1.05); }

.back-btn { display:inline-block; padding:8px 16px; margin-top:20px; background:var(--primary-color); border-radius:6px; text-decoration:none; color:white; }
.back-btn:hover { background:#16a34a; transform:scale(1.05); }
</style>
</head>
<body>
<div class="main">
<header>
    <div class="logo">Admin Dashboard</div>
    <div class="profile-container">
        <% 
            admin loggedAdmin = (admin) session.getAttribute("admin");
            String adminName = "Admin";
            String profileImg = "images/profile.webp";
            if (loggedAdmin != null) {
                if (loggedAdmin.getUsername() != null) adminName = loggedAdmin.getUsername();
                if (loggedAdmin.getProfileImage() != null && !loggedAdmin.getProfileImage().isEmpty()) profileImg = loggedAdmin.getProfileImage();
            }
        %>
        <span><%= adminName %></span>
        <img src="<%= request.getContextPath() + "/" + profileImg %>" alt="profile">
    </div>
</header>

<main class="mainContent">
<section class="section">
    <h2>Admin Management</h2>

    <div class="count-text">
        <h2>Total Admins: <%= request.getAttribute("adminsCount") != null ? request.getAttribute("adminsCount") : 0 %></h2>
    </div>

    <table>
        <thead>
            <tr>
                <th>No</th>
                <th>Profile</th>
                <th>Username</th>
                <th>Email</th>
                <th>Role</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            List<admin> adminList = (List<admin>) request.getAttribute("adminList");
            int count = 1;
            if (adminList != null) {
                for (admin a : adminList) {
        %>
            <tr>
                <td><%= count++ %></td>
                <td>
                    <% if(a.getProfileImage() != null && !a.getProfileImage().isEmpty()){ %>
                        <img src="<%= request.getContextPath() + "/uploads/" + a.getProfileImage() %>" alt="Profile">
                    <% } else { %>
                        <span><%= a.getUsername().substring(0, Math.min(2, a.getUsername().length())).toUpperCase() %></span>
                    <% } %>
                </td>
                <td><%= a.getUsername() %></td>
                <td><%= a.getEmail() %></td>
                <td><%= a.getRole() %></td>
                <td>
                    <form method="post" action="<%= request.getContextPath() %>/EditAdminServlet" style="display:inline;">
                        <input type="hidden" name="adminId" value="<%= a.getId() %>">
                        <button class="edit"><i class="fas fa-edit"></i> Edit</button>
                    </form>
                    <form method="post" action="<%= request.getContextPath() %>/DeleteAdminServlet" style="display:inline;" onsubmit="return confirm('Are you sure?');">
                        <input type="hidden" name="adminId" value="<%= a.getId() %>">
                        <button class="delete"><i class="fas fa-trash"></i> Delete</button>
                    </form>
                </td>
            </tr>
        <% 
                }
            } 
        %>
        </tbody>
    </table>

    <a href="<%= request.getContextPath() %>/AdminDashboardServlet" class="back-btn">Back</a>
</section>
</main>
</div>
</body>
</html>
