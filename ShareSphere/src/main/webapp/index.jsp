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
	                <a href="<%= request.getContextPath() %>/HomeServlet" class="nav-link active">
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
        <section id="home" class="section active">
            <section class="hero">
                <div class="container">
                    <div class="hero-container">
                        <div class="hero-content">
                            <h2>Unlock Collective Wisdom</h2>
                            <p>Join a community where knowledge flows freely between curious minds and passionate experts</p>
                            <!-- <a href="#" class="hero-cta">Get Started</a> -->
                        </div>
                        <div class="hero-image-container">
                            <img src="https://images.unsplash.com/photo-1573164713988-8665fc963095?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80" 
                                alt="People sharing knowledge" 
                                class="hero-image">
                        </div>
                    </div>
                </div>
            </section>

            <!-- Knowledge Showcase -->
            <section class="knowledge-showcase">
                <div class="container">
                    <div class="showcase-header">
                        <h2>Featured Insights</h2>
                        <p>Discover valuable knowledge shared by our community members</p>
                    </div>
                    <div class="showcase-grid">
                        <!-- Book Insight -->
                        <div class="knowledge-card">
                            <div class="card-image-container">
                                <img src="https://images.unsplash.com/photo-1544947950-fa07a98d237f?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80" alt="Book summary" class="card-image">
                                <span class="card-tag">Books</span>
                            </div>
                            <div class="card-content">
                                <h3>The Power of Atomic Habits</h3>
                                <p>Explore how tiny changes can create remarkable results in this comprehensive summary of James Clear's best-selling book on habit formation and personal growth.</p>
                                <!-- <a href="#" class="card-cta" data-target="books">Explore Books <i class="fas fa-arrow-right"></i></a> -->
                            </div>
                        </div>
                        
                        <!-- Business Insight -->
                        <div class="knowledge-card">
                            <div class="card-image-container">
                                <img src="https://images.unsplash.com/photo-1551434678-e076c223a692?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80" alt="Business idea" class="card-image">
                                <span class="card-tag">Business</span>
                            </div>
                            <div class="card-content">
                                <h3>Sustainable Business Models</h3>
                                <p>Discover innovative approaches to building eco-conscious companies that prioritize both profit and planetary health in today's competitive market.</p>
                                <!-- <a href="#" class="card-cta" data-target="business">Explore Insights <i class="fas fa-arrow-right"></i></a> -->
                            </div>
                        </div>
                        
                        <!-- Gardening Insight -->
                        <div class="knowledge-card">
                            <div class="card-image-container">
                                <img src="https://images.unsplash.com/photo-1466692476868-aef1dfb1e735?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80" alt="Gardening tips" class="card-image">
                                <span class="card-tag">Gardening</span>
                            </div>
                            <div class="card-content">
                                <h3>Urban Gardening Mastery</h3>
                                <p>Learn professional techniques for transforming small urban spaces into productive gardens, from balcony setups to vertical growing systems.</p>
                                <!-- <a href="#" class="card-cta" data-target="flower">Explore Insights <i class="fas fa-arrow-right"></i></a> -->
                            </div>
                        </div>
                        
                        <!-- Cooking Insight -->
						<div class="knowledge-card">
						    <div class="card-image-container">
						        <img src="https://images.unsplash.com/photo-1600891964599-f61ba0e24092?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80" 
						             alt="Cooking tips" class="card-image">
						        <span class="card-tag">Cooking</span>
						    </div>
						    <div class="card-content">
						        <h3>Master Culinary Techniques</h3>
						        <p>Discover professional cooking tips and recipes to elevate your home meals, from quick weeknight dishes to gourmet creations.</p>
						        <!-- <a href="#" class="card-cta" data-target="cooking">Explore Insights <i class="fas fa-arrow-right"></i></a> -->
						    </div>
						</div>
                    </div>
                </div>
            </section>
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
