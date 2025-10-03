<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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

    <!-- Icons + Styles -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/index.css">
</head>
<body style="font-family:time new roman">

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
        <%
		    dao.users loggedUser = (dao.users) session.getAttribute("user");
		    String profileImg;
		
		    if (loggedUser != null && loggedUser.getProfileImage() != null && !loggedUser.getProfileImage().isEmpty()) {
		        profileImg = request.getContextPath() + "/uploads/" + loggedUser.getProfileImage();
		    } else {
		        // Make sure the image exists in webapp/images/
		        profileImg = request.getContextPath() + "/images/profile.webp";
		    }
		%>
		
		<div class="header-right">
		    <% if (loggedUser != null) { %>
		        <span id="username" style="font-weight:bold;"><%= loggedUser.getUsername() %></span>
		        <a href="<%= request.getContextPath() %>/user/setting.jsp">
		            <img src="<%= profileImg %>" alt="Profile"
		                 style="width:40px; height:40px; border-radius:50%;" />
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
	                <a href="<%= request.getContextPath() %>/HomeServlet" class="nav-link ">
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
	                <a href="<%= request.getContextPath() %>/UserBookServlet" class="nav-link active">
	                    <i class="fas fa-book"></i> Books
	                </a>
	            </li>
	            <li>
	                <a href="<%= request.getContextPath() %>/UserReviewServlet" class="nav-link">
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
        <!-- Books Section -->
        <%@ page import="java.util.List" %>
		<%@ page import="dao.Book" %>
		
		<section id="books" class="table">
		    <div class="posts-container" id="postsContainer">
		        <h1 id="postsHeading" style="text-align: center;">Books Shelf</h1>
		        <p class="write-effect">Explore books and unlock your potential..</p>
		
		        <div class="posts-grid" id="postsGrid">
		            <%
		                List<Book> books = (List<Book>) request.getAttribute("books");
		                if (books != null && !books.isEmpty()) {
		                    for (Book book : books) {
		            %>
		            <div class="post-card">
		                <% if (book.getImagePath() != null && !book.getImagePath().isEmpty()) { %>
		                    <img src="<%= book.getImagePath() %>" alt="<%= book.getName() %>" class="post-image">
		                <% } %>
		                <div class="post-content">
		                    <div class="post-title"><%= book.getName() %></div>
		                    <div class="post-text">By 
		                        <span style="font-weight:bold; color:var(--primary-color)">
		                            <%= book.getAuthor() %>
		                        </span>
		                    </div>
		                    <div style="display:flex;">
							    <% if (loggedUser != null) { %>
							        <!-- If logged in, allow viewing book details -->
							        <a href="BookDetailServlet?id=<%= book.getId() %>" class="btn-read-more">View More</a>
							    <% } else { %>
							        <!-- If not logged in, show login alert -->
							        <a href="#" class="btn-read-more" 
							           onclick="alert('Please login first to view book details.'); return false;">
							            View More
							        </a>
							    <% } %>
							</div>
		                </div>
		            </div>
		            <% 
		                    }
		                } else { 
		            %>
		                <p>No books available.</p>
		            <% } %>
		        </div>
		
		        <div id="postDetailView" class="hidden">
		            <div id="detailedPostContent"></div>
		            <button id="backButton" class="backButton" style="margin-top: 20px;">← Back</button>
		        </div>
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

    <!-- JavaScript -->
    <script src="<%= request.getContextPath() %>/js/index.js"></script>
    
</body>
</html>
