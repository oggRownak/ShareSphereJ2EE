<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="dao.users" %>

<%
    // Ensure user is logged in
    users currentUser = null;
    if (session != null) { 
        currentUser = (users) session.getAttribute("user"); 
    }
    if (currentUser == null) {
        response.sendRedirect("../login.jsp");
        return;
    }

    // Show success/error messages from session
    String success = (String) session.getAttribute("successMessage");
    String error = (String) session.getAttribute("errorMessage");
    if (success != null) session.removeAttribute("successMessage");
    if (error != null) session.removeAttribute("errorMessage");

    // Build profile image URL
    String profileImagePath = null;
    if (currentUser.getProfileImage() != null && !currentUser.getProfileImage().isEmpty()) {
        profileImagePath = request.getContextPath() + "/uploads/" + currentUser.getProfileImage();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>User Settings</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />
<style>
:root{
    --primary-color: #22c55d;
    --secondary-color: #077a31;
    --text-color: #1F2937;
    --bg-color: #F8FAF9;
}
body { margin: 0; font-family: 'Times New Roman', Times, serif; background: #1e2a3841; }
.container { margin: 50px; display: flex; height: 600px; }
.sidebar { background: #1e2a38; color: white; width: 300px; padding: 30px 20px; display: flex; flex-direction: column; align-items: center; border-radius: 20px 0 0 20px; }
.sidebar .back { align-self: flex-start; margin-bottom: 20px; cursor: pointer; color: #fff; font-size: 16px; }
.sidebar .back:hover { color: var(--primary-color); }
.avatar, .avatarImg { background-color: #3b82f6; border-radius: 50%; border: 2px solid var(--primary-color); font-size: 36px; color: white; display: flex; align-items: center; justify-content: center; margin-bottom: 15px; overflow: hidden;width:100px;height:100px; }
.avatar img, .avatarImg img { width: 100%; height: 100%; object-fit: cover; }
.sidebar h3, .sidebar p { margin: 5px 0; text-align: center; }
.main { background: white; flex: 1; padding: 40px; border-radius: 0 20px 20px 0; position: relative; }
.main h2 { margin-bottom: 30px; }
.form-group { margin-bottom: 20px; }
.form-group label { display: block; margin-bottom: 5px; }
.form-group input[type="file"] { display: none; }
.form-group label[for="profileImage"] { display: inline-block; background-color: var(--primary-color); color: #fff; padding: 10px 18px; border-radius: 8px; cursor: pointer; font-size: 15px; margin-bottom: 8px; transition: background 0.2s; }
.form-group label[for="profileImage"] i { margin-right: 10px; vertical-align: middle; }
.form-group label[for="profileImage"]:hover { transform: scale(1.05); background-color: var(--secondary-color); }
.form-group input { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 8px; }
.btn { background-color: var(--primary-color); color: white; border: none; padding: 10px 20px; border-radius: 8px; cursor: pointer; font-size: 16px; }
.btn:hover { transform: scale(1.05); background-color: var(--secondary-color); }
</style>
</head>

<body>
<%-- Alerts --%>
<% if(success != null){ %>
    <script>alert("<%= success %>");</script>
<% } %>
<% if(error != null){ %>
    <script>alert("<%= error %>");</script>
<% } %>

<div class="container">
    <div class="sidebar">
        <div class="back" onclick="goBack()"><i class="fas fa-arrow-left"></i> &nbsp;Back</div>
        <div class="avatar" id="sidebarAvatar">
            <%
                if(profileImagePath != null){
            %>
                <img src="<%= profileImagePath %>" alt="avatar"/>
            <%
                } else {
                    String initials = currentUser.getUsername();
                    initials = initials.length() >= 2 ? initials.substring(0,2).toUpperCase() : initials.toUpperCase();
                    out.print(initials);
                }
            %>
        </div>
        <h3 id="sidebarUsername"><%= currentUser.getUsername() %></h3>
        <p id="sidebarEmail"><%= currentUser.getEmail() %></p>
        <hr style="width: 80%; border: 0; border-top: 1px solid #fff; margin: 18px 0;">
        <div style="margin: 30px 0 0 70px; width: 100%;">
            <a href="#settingsForm" style="display: flex; align-items: center; color: white; text-decoration: none; padding: 10px 0;"><i class="fas fa-user" style="margin-right: 12px; font-size: 18px;"></i>Account</a>
            <a href="#securitySection" style="display: flex; align-items: center; color: white; text-decoration: none; padding: 10px 0;"><i class="fas fa-shield-alt" style="margin-right: 12px; font-size: 18px;"></i>Security</a>
            <a href="<%= request.getContextPath() %>/LogoutServlet" style="display: flex; align-items: center; color: white; text-decoration: none; padding: 10px 0;">
                <i class="fas fa-sign-out-alt" style="margin-right: 12px; font-size: 18px;"></i> Logout
            </a>
        </div>
    </div>

    <div style="flex:1; display:flex; flex-direction:column;">
        <div class="main" id="settingsForm">
            <h2>Account Details</h2>
            <div style="display: flex; padding-left: 50px; align-items: center; margin-bottom: 25px;">
                <div class="avatarImg" style="width:120px; height:120px; font-size:28px; margin-right:20px;" id="mainAvatar">
                    <%
                        if(profileImagePath != null){
                    %>
                        <img src="<%= profileImagePath %>" alt="profile"/>
                    <%
                        } else {
                            String initials = currentUser.getUsername();
                            initials = initials.length() >= 2 ? initials.substring(0,2).toUpperCase() : initials.toUpperCase();
                            out.print(initials);
                        }
                    %>
                </div>
                <div style="gap: 10px; display: flex; flex-direction: column;">
                    <div style="font-size:20px; font-weight:bold;" id="mainUsername"><%= currentUser.getUsername() %></div>
                    <div style="color:#555;" id="mainEmail"><%= currentUser.getEmail() %></div>
                </div>
            </div>
            <div class="form-group">
                <label>Name</label>
                <input type="text" value="<%= currentUser.getUsername() %>" disabled />
            </div>
            <div class="form-group">
                <label>Email</label>
                <input type="text" value="<%= currentUser.getEmail() %>" disabled />
            </div>
        </div>

        <div class="main" id="securitySection" style="display:none;">
            <h2>Security & Settings</h2>
            <form action="<%=request.getContextPath()%>/UserProfileUpdateServlet" method="post" enctype="multipart/form-data">
                <input type="hidden" name="userId" value="<%= currentUser.getId() %>" />
                <div class="form-group">
                    <input type="file" name="profileImage" id="profileImage" accept="image/*"/>
                    <label for="profileImage"><i class="fas fa-upload"></i>Select Profile Image</label>
                </div>
                <div class="form-group">
                    <label for="username">Change Name:</label>
                    <input type="text" name="username" id="username" value="<%= currentUser.getUsername() %>" />
                </div>
                <div class="form-group">
                    <label for="currentPassword">Current Password:</label>
                    <input type="password" name="currentPassword" id="currentPassword" required/>
                </div>
                <div class="form-group">
                    <label for="newPassword">New Password:</label>
                    <input type="password" name="newPassword" id="newPassword" />
                </div>
                <button class="btn" type="submit">Save Changes</button>
            </form>
        </div>
    </div>
</div>

<script>
function showSection(sectionId) {
    const sections = ['settingsForm','securitySection'];
    sections.forEach(id => {
        const el = document.getElementById(id);
        el.style.display = id === sectionId ? 'block' : 'none';
    });
}
document.querySelectorAll('.sidebar a').forEach(link => {
    link.addEventListener('click', function (e) {
        const href = link.getAttribute('href');
        if(href.startsWith('#')) { e.preventDefault(); showSection(href.substring(1)); }
    });
});
function goBack() { window.location.href = "../index.jsp"; }
</script>
</body>
</html>
