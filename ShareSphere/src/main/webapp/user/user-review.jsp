<%@ page import="java.util.List" %>
<%@ page import="dao.Review" %>
<%@ page import="dao.users" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Fetch reviews from request attribute
    List<Review> reviews = (List<Review>) request.getAttribute("reviews");
    users loggedUser = (users) session.getAttribute("user");
    String profileImg;

    if (loggedUser != null && loggedUser.getProfileImage() != null && !loggedUser.getProfileImage().isEmpty()) {
        profileImg = request.getContextPath() + "/uploads/" + loggedUser.getProfileImage();
    } else {
        profileImg = request.getContextPath() + "/images/profile.webp";
    }
%>

<!DOCTYPE html>
<html lang="my">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg'
        width='40' height='40' viewBox='0 0 48 48' fill='none'%3E%3Ccircle cx='24' cy='24' r='20' 
        fill='%2322C55E'/%3E%3Ccircle cx='16' cy='20' r='4' fill='white'/%3E%3Ccircle cx='24' cy='32' r='4' 
        fill='white'/%3E%3Ccircle cx='32' cy='20' r='4' fill='white'/%3E%3Cpath d='M16 20L24 32L32 20' 
        stroke='white' stroke-width='2'/%3E%3C/svg%3E">
    <title>ShareSphere</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/index.css">
    <style>
      .review-section {
  padding: 0 20px;
  text-align: center;
}

#writeReviewBox {
  display: flex;
  flex-direction: row;
  justify-content: center;
  gap: 16px;
  margin-bottom: 30px;
}


.review-box {
  display: flex;
  gap: 30px;                       /* space between cards */
  overflow-x: auto;                 /* horizontal scroll */
  overflow-y: hidden;
  margin:0 5% 0 2%;
  padding-left:200px;
  justify-content: center;
  width:95%;
  scroll-behavior: smooth;
  -webkit-overflow-scrolling: touch;
  flex-wrap: nowrap;                /* single row */
}

.review-box::-webkit-scrollbar {
  height: 6px;
}

.review-box::-webkit-scrollbar-thumb {
  background: rgba(0, 0, 0, 0.2);
  border-radius: 10px;
}

.review-box::-webkit-scrollbar-track {
  background: transparent;
}

.review-card {
  flex: 0 0 auto;       /* do not shrink or grow */
  width: 250px;
  height: 320px;
  border-radius: 20px;
  background: rgba(255, 255, 255, 0.8);
  backdrop-filter: blur(12px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
  display: flex;
  flex-direction: column;
  align-items: center;
  text-align: center;
  padding: 25px 20px;
  transition: all 0.35s ease;
  position: relative;
}


.review-card:hover {
  transform: translateY(-12px) scale(1.03);
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
}

.review-card img {
  width: 85px;
  height: 85px;
  border-radius: 50%;
  border: 4px solid var(--primary-color, #28a745);
  object-fit: cover;
  margin-bottom: 12px;
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.15);
}

.review-card h4 {
  margin: 8px 0;
  font-size: 1.15rem;
  font-weight: 700;
  color: #222;
}

.review-card p {
  font-size: 0.92rem;
  color: #444;
  line-height: 1.5;
  width: 220px;
  margin: 10px 0;
  padding: 0 10px;
  white-space: normal; /* allow line breaks */
  overflow: visible;   /* show all content */
  display: block;      /* default block behavior */
}


    </style>
</head>
<body style="font-family:time new roamn;">

<!-- Header -->
<header class="header">
    <div class="header-left">
        <button class="header-toggle" id="headerToggle">
            <i class="fas fa-bars"></i>
        </button>
        <div class="header-title">
            <svg width="40" height="40" viewBox="0 0 48 48" fill="none">
                <circle cx="24" cy="24" r="20" fill="#22C55E"/>
                <circle cx="16" cy="20" r="4" fill="white"/>
                <circle cx="24" cy="32" r="4" fill="white"/>
                <circle cx="32" cy="20" r="4" fill="white"/>
                <path d="M16 20L24 32L32 20" stroke="white" stroke-width="2"/>
            </svg>
            ShareSphere
        </div>
    </div>
    <div class="header-right">
        <% if (loggedUser != null) { %>
            <span id="username" style="font-weight:bold;"><%= loggedUser.getUsername() %></span>
            <a href="<%= request.getContextPath() %>/user/setting.jsp">
                <img src="<%= profileImg %>" alt="Profile" style="width:40px; height:40px; border-radius:50%;" />
            </a>
        <% } else { %>
            <a href="<%= request.getContextPath() %>/login.jsp" class="login-btn">Login</a>
        <% } %>
    </div>
</header>

<!-- Overlay for sidebar -->
<div class="overlay" id="overlay"></div>

<!-- Sidebar -->
<aside class="sidebar" id="sidebar">
	    <nav>
	        <ul class="nav">
	            <li>
	                <a href="<%= request.getContextPath() %>/HomeServlet" class="nav-link">
	                    <i class="fas fa-home"></i> Home
	                </a>
	            </li>
	            <li>
	                <a href="<%= request.getContextPath() %>/UserProductServlet" class="nav-link">
	                    <i class="fas fa-lightbulb"></i> Domestic Products
	                </a>
	            </li>
	            <li>
	                <a href="<%= request.getContextPath() %>/UserGardenServlet" class="nav-link">
	                    <i class="fas fa-seedling"></i> Gardening
	                </a>
	            </li>
	            <li>
	                <a href="<%= request.getContextPath() %>/UserCookingServlet" class="nav-link">
	                    <i class="fa-solid fa-utensils"></i> Cooking
	                </a>
	            </li>
	            <li>
	                <a href="<%= request.getContextPath() %>/UserBookServlet" class="nav-link">
	                    <i class="fas fa-book"></i> Books
	                </a>
	            </li>
	            <li>
	                <a href="<%= request.getContextPath() %>/UserReviewServlet" class="nav-link active">
	                    <i class="fas fa-pen"></i> Review
	                </a>
	            </li>
	            <li>
	                <a href="<%= request.getContextPath() %>/UserContactServlet" class="nav-link">
	                    <i class="fas fa-comments"></i> Contact Us
	                </a>
	            </li>
	        </ul>
	    </nav>
	</aside>

<!-- Main Content -->
<main class="main-content" id="mainContent">
    <section id="share" class="review-section">
        <h1 style="text-align: center; margin-top:60px;">What Our Users Say</h1>

        <!-- Add Review Box -->
       <%@ page import="dao.users" %>
		<%@ page import="dao.Review" %>
		
		<%
		    users loggedInUser = (users) session.getAttribute("user");
		%>
		
		<div id="writeReviewBox">
		    <%
		        if (loggedUser != null) {
		    %>
		        <form action="<%=request.getContextPath()%>/AddReviewServlet" method="post">
		            <textarea name="reviewText" placeholder="Write your review here..."
		                      style="width: 100%; padding: 12px; border-radius: 10px; border: 1px solid #ccc; font-size: 15px;"></textarea>
		            <button type="submit"
		                    style="margin-top: 10px; padding: 10px 20px; background-color: var(--primary-color); color: white; border: none; border-radius: 6px; cursor: pointer;">
		                Submit Review
		            </button>
		        </form>
		    <%
		        } else {
		    %>
		        <p style="font-size: 16px; color: #555;">
		            <a href="<%= request.getContextPath() %>/login.jsp" 
		               style="color: var(--primary-color); font-weight: bold; text-decoration: none;">
		               Login
		            </a> to write a review.
		        </p>
		    <%
		        }
		    %>
		</div>



        <!-- Reviews List -->
        <div class="review-box">
		    <%
		        if (reviews != null && !reviews.isEmpty()) {
		            for (Review fb : reviews) {
		                String userImg = (fb.getProfileImage() != null && !fb.getProfileImage().isEmpty())
		                        ? (request.getContextPath() + "/uploads/" + fb.getProfileImage())
		                        : (request.getContextPath() + "/images/profile.webp"); // default
		    %>
		        <div class="review-card">
		            <img src="<%= userImg %>" alt="User Profile">
		            <h4><%= (fb.getUsername() != null && !fb.getUsername().isEmpty()) ? fb.getUsername() : "Anonymous" %></h4>
		            <p><%= fb.getReviewText() %></p>
		        </div>
		    <%
		            }
		        } else {
		    %>
		        <p class="no-reviews">No reviews found.</p>
		    <% } %>
		</div>
    </section>

    <!-- Footer -->
    <footer class="footer" style="display: flex; justify-content: space-between; align-items: center;">
        <div class="header-title">
            <svg width="40" height="40" viewBox="0 0 48 48" fill="none">
                <circle cx="24" cy="24" r="20" fill="#22C55E"/>
                <circle cx="16" cy="20" r="4" fill="white"/>
                <circle cx="24" cy="32" r="4" fill="white"/>
                <circle cx="32" cy="20" r="4" fill="white"/>
                <path d="M16 20L24 32L32 20" stroke="white" stroke-width="2"/>
            </svg>
            ShareSphere
        </div>
        <p>© 2025 ShareSphere. All Rights Reserved.</p>
        <div class="footer_icon">
            <a href="#"><i class="fab fa-facebook-f"></i></a>
            <a href="#"><i class="fab fa-tiktok"></i></a>
            <a href="#"><i class="fab fa-telegram"></i></a>
        </div>
    </footer>
</main>

<script src="<%= request.getContextPath() %>/js/index.js"></script>
</body>
</html>
