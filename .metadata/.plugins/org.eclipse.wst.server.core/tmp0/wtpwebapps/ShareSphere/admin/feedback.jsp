<%@ page import="java.util.List" %>
<%@ page import="dao.Review" %>
<%@ page import="dao.admin" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Get reviews passed from servlet
    List<Review> reviews = (List<Review>) request.getAttribute("reviews");

    // Admin info from session
    admin loggedAdmin = (admin) session.getAttribute("admin");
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

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>ShareSphere Reviews Page</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">

    <style> 
    body { font-family: "time new roman; margin:0; padding:0; } 
    header { display:flex; justify-content:space-between; align-items:center; padding:20px; background:#22C55E; color:white; } 
    header .logo { font-size:24px; font-weight:bold; } 
    header .profile-container { display:flex; align-items:center; gap:10px; } 
    header .profile-container img { width:40px; height:40px; border-radius:50%; } 
    .mainContent { padding:20px; } 
    .count-text { margin-bottom:10px; font-weight:bold;font-size:18px; } 
    button.delete { background:#dc3545; color:white; border:none; padding:6px 12px; border-radius:4px; cursor:pointer; } 
    button.delete:hover { background:#a71d2a; } 
    .backBtn { padding:8px 14px; border:none; border-radius:4px; cursor:pointer; background:#22C55E; margin-top:20px; } 
    .backBtn a { color:white; text-decoration:none; } 
    </style>
</head>
<body>
<div class="main-container" id="dashboard-container">
    <header>
        <div class="logo">Admin Dashboard</div>
        <div class="profile-container">
            <span id="adminName"><%= adminName %></span>
            <img id="adminProfileImg" src="<%= profileImg %>" alt="profile">
        </div>
    </header>

    <main id="mainContent" class="mainContent">
        <section id="reviews" class="table">
            <h1>User Reviews</h1>
            <div class="count-text" style="color: black;">
                Total Reviews: <%= (reviews != null ? reviews.size() : 0) %>
            </div>

            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>No</th>
                            <th>Username</th>
                            <th>Review</th>
                            <th>Created At</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (reviews != null && !reviews.isEmpty()) {
                                int i = 1;
                                for (Review r : reviews) {
                        %>
                        <tr>
                            <td><%= i++ %></td>
                            <td><%= r.getUsername() != null ? r.getUsername() : "" %></td>
                            <td class="review-text"><%= r.getReviewText() %></td>
                            <td><%= r.getCreatedAt() %></td>
                            <td>
                                <form method="post" action="<%=request.getContextPath()%>/FeedbackServlet">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="<%= r.getId() %>">
                                    <button type="submit" class="delete">Delete</button>
                                </form>
                            </td>
                        </tr>
                        <%      }
                            } else { %>
                        <tr>
                            <td colspan="5" style="text-align:center;">No reviews found.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>

            <div>
                <button class="backBtn">
                    <a href="<%=request.getContextPath()%>/AdminDashboardServlet">Back</a>
                </button>
            </div>
        </section>
    </main>
</div>
</body>
</html>
