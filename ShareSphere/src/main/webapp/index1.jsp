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
<body>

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
                <li><div class="nav-link active" data-section="home"><i class="fas fa-home"></i> Home</div></li>
                <li><div class="nav-link" data-section="business"><i class="fas fa-lightbulb"></i> Domestic Products</div></li>
                <li><div class="nav-link" data-section="flower"><i class="fas fa-seedling"></i> Gardening</div></li>
                <li><div class="nav-link" data-section="foods"><i class="fa-solid fa-utensils"></i> Cooking</div></li>
                <li><div class="nav-link" data-section="books"><i class="fas fa-book"></i> Books</div></li>
                <li><div class="nav-link" data-section="share"><i class="fas fa-pen"></i> Review</div></li>
                <li><div class="nav-link" data-section="contact"><i class="fas fa-comments"></i> Contact Us</div></li>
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

        <!-- Books Section -->
        <%@ page import="java.util.List" %>
		<%@ page import="dao.Book" %>
		
		<section id="books" class="section">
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
		                        <a href="BookDetailServlet?id=<%= book.getId() %>" class="btn-read-more">View More</a>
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

        <!-- Business Ideas Section -->
        <section id="business" class="section">
            <div class="posts-container" id="businessContainer">
                <h1 id="businessHeading" style="text-align: center;">Domestic Products Tips</h1>
                <p class="write-effect">Discover tips and ideas for creating and selling domestic products.</p>
                <div class="posts-grid" id="businessGrid"></div>
                <div id="businessDetailView" class="hidden">
                    <div id="businessDetailContent"></div>
                    <button id="businessBackButton" class="backButton" style="margin-top: 20px;">← Back</button>
                </div>
            </div>
        </section>


        <!-- Flower Planting Section -->
        <section id="flower" class="section">
            <div class="posts-container" id="postsContainer">
                <h1 id="postsHeading" style="text-align: center;">Gardening Tips</h1>
                <p class="write-effect">Learn professional techniques for transforming small urban spaces into productive gardens.</p>
                <div class="posts-grid" id="postsGrid"></div>
                <div id="postDetailViewp" class="hidden-plant">
                    <div id="detailedPostContentp"></div>
                    <button id="backButton" class="backButton" style="margin-top: 20px;">← Back</button>
                </div>
            </div>
        </section>


        <!-- Cooking Section -->
         <section id="foods" class="section">
            <div class="post-container" id="postsContainer">
                <h1 id="cookingHeading" style="text-align: center;">Cooking Tips</h1>
                <p class="write-effect">Discover tips and recipes for cooking delicious meals.</p>
                <div class="posts-grid" id="cookingGrid"></div>
                <div id="cookingDetailView" class="hidden">
                    <div id="cookingDetailContent"></div>
                    <button id="cookingBackButton" class="backButton" style="margin-top: 20px;">← Back</button>
                </div>
            </div>
         </section>


        <!-- User Review Section -->			
			<section id="share" class="section">
			    <h1 style="text-align: center;">What Our Users Say</h1>
			    <div id="writeReviewBox" style="display: flex; flex-direction: column; margin-bottom: 30px;">
			        <textarea id="reviewText" placeholder="Write your review here..."
			                  style="width: 100%; padding: 12px; border-radius: 10px; border: 1px solid #ccc; font-size: 15px;"></textarea>
			        <button onclick="submitReview()"
			                style="margin-top: 10px; margin-left: 10px; padding: 10px 20px; background-color: var(--primary-color); color: white; border: none; border-radius: 6px; cursor: pointer;">
			            Submit Review
			        </button>
			    </div>
			    <div class="review-box" id="feedbackContainer">
			        <%-- <img src="${reviewUser.profileImage || '../images/profile.webp" alt="User Profile image">
		            <h4>${reviewUser.fullName || reviewUser.username}</h4>
		            <p>${fb.text}</p> --%>
			    </div>
			</section>
			
			

        <!-- Contact Section  -->
         <section id="contact" class="section">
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
    <script src="<%= request.getContextPath() %>/js/user-books.js"></script>
    <script src="<%= request.getContextPath() %>/js/planting.js"></script>
    <script src="<%= request.getContextPath() %>/js/user-review.js"></script>
    <script src="<%= request.getContextPath() %>/js/user-contact.js"></script>
    <script src="<%= request.getContextPath() %>/js/business.js"></script>
</body>
</html>
