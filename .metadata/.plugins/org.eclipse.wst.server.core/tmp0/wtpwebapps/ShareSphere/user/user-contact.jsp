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
	                <a href="<%= request.getContextPath() %>/UserContactServlet" class="nav-link active">
	                    <i class="fas fa-comments"></i> Contact Us
	                </a>
	            </li>
	        </ul>
	    </nav>
	</aside>

    <!-- Main Content -->
    <main class="main-content" id="mainContent">
        
        <!-- Contact Section  -->
         <section id="contact" class="table" style="margin-top:60px;">
            <h1 class="section-title" style="text-align: center;">Contact Us</h1>
            <div class="contact-container">
                <div class="map-container">
                    <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d1066.233120550362!2d96.41722091000796!3d18.973222270068554!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x30c5d98b63099f13%3A0xb2e135f63556ab5c!2smain!5e1!3m2!1sen!2smm!4v1753619196981!5m2!1sen!2smm" 
                        width="100%" 
                        height="100%" 
                        style="border:0;" 
                        allowfullscreen="" 
                        loading="lazy" 
                        referrerpolicy="no-referrer-when-downgrade">
                    </iframe> 
                </div>
                <form id="contactForm" class="contact-form" action="<%=request.getContextPath()%>/UserMessageServlet" method="post">
				    <input type="text" name="name" id="name" placeholder="Your Name" required />
				    <input type="email" name="email" id="email" placeholder="Your Email" required />
				    <input type="text" name="subject" id="subject" placeholder="Subject" required />
				    <textarea name="message" id="message" rows="5" placeholder="Your Message" required></textarea>
				    <button type="submit">Send Message</button>
				</form>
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
