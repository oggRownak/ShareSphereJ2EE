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
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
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
</head>
<body>    
    <aside>
        <h2>
            <svg width="40" height="40" viewBox="0 0 48 48" fill="none">
                <circle cx="24" cy="24" r="20" fill="#22C55E"/>
                <circle cx="16" cy="20" r="4" fill="white"/>
                <circle cx="24" cy="32" r="4" fill="white"/>
                <circle cx="32" cy="20" r="4" fill="white"/>
                <path d="M16 20L24 32L32 20" stroke="white" stroke-width="2"/>
            </svg> 
            ShareSphere
        </h2>
        <a href="#dashboard-container" class="Dashboard active" data-section="dashboard">
            <i class="fas fa-chart-line"></i> Dashboard
        </a>
        <a href="#" data-section="books">
            <i class="fas fa-book"></i> Books
        </a>
        <a href="#" data-section="business-ideas">
            <i class="fas fa-lightbulb"></i> Domestic Products 
        </a>
        <a href="#" data-section="flowers-planting">
            <i class="fas fa-seedling"></i> Gardening
        </a>
        <a href="#" data-section="cooking-ideas">
            <i class="fas fa-utensils"></i> Cooking
        </a>
        <a href="#" data-section="contact">
            <i class="fas fa-envelope"></i> Contact 
        </a>
        <a href="#" data-section="feedback">
            <i class="fas fa-comments"></i> Feedback
        </a>
        <a href="#" data-section="users">
            <i class="fas fa-users"></i> Users
        </a>
        <a href="#" data-section="admins">
            <i class="fas fa-user-shield"></i> Admins
        </a>
        <a href="#" data-section="settings">
            <i class="fas fa-cog"></i> Settings
        </a>
    </aside>

    <div class="main" id="dashboard-container">
        <header>
            <div class="logo">Admin Dashboard</div>
            <div class="profile-container">
                <span id="adminName">Admin</span>
                <img id="adminProfileImg" src="../images/profile.webp" alt="profile">
            </div>
        </header>

        <main id="mainContent">
            <!-- Dashboard Section -->
            <section id="dashboard" class="section active">
                <div class="dashboard">
                    <div class="card">
                        <i class="fas fa-book"></i>
                        <h3>Total Books</h3>
                        <div class="count" id="count-books">0</div>
                    </div>
                    <div class="card">
                        <i class="fas fa-lightbulb"></i>
                        <h3>Total Domestic Posts</h3>
                        <div class="count" id="count-posts">0</div>
                    </div>
                    <div class="card">
                        <i class="fas fa-seedling"></i>
                        <h3>Total Gardening Posts</h3>
                        <div class="count" id="count-planting">0</div>
                    </div>
                    <div class="card">
                        <i class="fas fa-users"></i>
                        <h3>Total Users</h3>
                        <div class="count" id="count-users">0</div>
                    </div>
                    <div class="card">
                        <i class="fas fa-user-shield"></i>
                        <h3>Total Admins</h3>
                        <div class="count" id="count-admins">0</div>
                    </div>
                </div>
            </section>

            <!-- Books Management Section -->
            <section id="books" class="section">
                <h1>Books Management</h1>
                <div class="count-text">
                    <h2>Total Books Posts: <span id="totalBooksCount">0</span></h2>
                </div>

                <div class="table-container">
                    <button type="button" onclick="BooksModule.showForm()" style="margin-bottom: 10px;">Add New Book</button>
                    <table>
                    <thead>
                        <tr>
                        <th>No</th>
                        <th>Thumbnail</th>
                        <th>Name</th>
                        <th>Author</th>
                        <th>Description</th>
                        <th>PDF</th>
                        <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody id="bookTableBody"></tbody>
                    </table>
                </div>

                <!-- Overlay -->
                <div class="popup-overlay hidden" id="bookOverlay"></div>

                <!-- Form -->
                <div class="popup-container hidden" id="bookFormContainer" style="height: fit-content;">
                    <h2 id="bookFormTitle">Add New Book</h2>
                    <form id="bookForm">
                    <input type="hidden" id="bookId">

                    <label>Book Name:</label>
                    <input type="text" id="bookName" required>

                    <label>Author:</label>
                    <input type="text" id="bookAuthor" required>

                    <label>Description:</label>
                    <textarea id="bookDescription" rows="3" required></textarea>

                    <label for="bookImage"><i class="fas fa-upload"></i> Add Thumbnail</label>
                    <input type="file" id="bookImage" accept="image/*" style="display: none;">

                    <label for="bookPDF"><i class="fas fa-upload"></i> Add Book PDF</label>
                    <input type="file" id="bookPDF" accept="application/pdf" style="display: none;">

                    <button type="submit">Save Book</button>
                    <button type="button" onclick="BooksModule.hideForm()" class="cancel-button">Cancel</button>
                    </form>
                </div>
            </section>
            

            <!-- Business Ideas Section -->
            <section id="business-ideas" class="section">
                <h1>Domestic Products Management</h1>
                <div class="count-text">
                    <h2>Total Business Posts: <span id="totalBusinessCount">0</span></h2>
                </div>
                <div class="table-container">
                    <button onclick="BusinessModule.showForm()" style="margin-bottom: 10px;">Add New Business Idea</button>
                    <table>
                        <thead>
                            <tr>
                                <th>No</th>
                                <th>Thumbnail</th>
                                <th>Name</th>
                                <th>Cost</th>
                                <th>Description</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody id="businessTableBody"></tbody>
                    </table>
                </div>
                <div class="popup-overlay hidden" id="businessOverlay" onclick="BusinessModule.hideForm()"></div>
                <div class="popup-container hidden" id="businessFormContainer" style="height: fit-content;">
                    <h2 id="businessFormTitle">Add New Domestic Post</h2>
                    <form id="businessForm">
                        <input type="hidden" id="businessId">
                        <label>Name:</label>
                        <input type="text" id="businessName" required>
                        <label>Cost:</label>
                        <input type="number" id="businessCost" required>
                        <label>Description:</label>
                        <textarea id="businessDescription" rows="3" required></textarea>
                        <label for="businessImage"><i class="fas fa-upload"></i> Add Thumbnail</label>
                        <input type="file" id="businessImage" accept="image/*" style="display: none;">
                        <button type="submit">Save Business</button>
                        <button type="button" onclick="BusinessModule.hideForm()" class="cancel-button">Cancel</button>
                    </form>
                </div>
            </section>

            
<!-- FLOWERS PLANTING -->
            <section id="flowers-planting" class="section">
                <h1>Gardening Posts Management</h1>
                <div class="count-text">
                    <h2>Total Plant Posts: <span id="totalPlantsCount">0</span></h2>
                </div>

                <div class="table-container">
                    <button onclick="PlantsModule.showForm()" style="margin-bottom: 10px;">Add New Plant</button>
                    <table>
                        <thead>
                            <tr>
                                <th>No</th>
                                <th>Thumbnail</th>
                                <th>Name</th>
                                <th>Cost</th>
                                <th>Description</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody id="plantTableBody"></tbody>
                    </table>
                </div>

                <!-- Overlay -->
                <div class="popup-overlay hidden" id="plantOverlay" onclick="PlantsModule.hideForm()"></div>

                <!-- Form -->
                <div class="popup-container hidden" id="plantFormContainer" style="height: fit-content;">
                    <h2 id="plantFormTitle">Add New Plant</h2>
                    <form id="plantForm">
                        <input type="hidden" id="plantId">

                        <label>Plant Name:</label>
                        <input type="text" id="plantName" required>

                        <label>Cost:</label>
                        <input type="number" id="plantCost" required>

                        <label>Description:</label>
                        <textarea id="plantDescription" rows="3" required></textarea>

                        <label for="plantImage"><i class="fas fa-upload"></i> Add Thumbnail</label>
                        <input type="file" id="plantImage" accept="image/*" style="display: none;">

                        <button type="submit" onclick="save()">Save Plant</button>
                        <button type="button" onclick="PlantsModule.hideForm()" class="cancel-button">Cancel</button>
                    </form>
                </div>
            </section>

            <!-- Cooking Ideas -->
             <section id="cooking-ideas" class="section">
                <h1>Cooking Posts Management</h1>
                <div class="count-text">
                    <h2>Total Cooking Posts: <span id="totalpostCount">0</span></h2>
                </div>

                <div class="table-container">
                    <button onclick="CookingModule.showForm()" style="margin-bottom: 10px;">Add New Post</button>
                    <table>
                        <thead>
                            <tr>
                                <th>No</th>
                                <th>Thumbnail</th>
                                <th>Name</th>
                                <th>Cost</th>
                                <th>Description</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody id="cookingTableBody"></tbody>
                    </table>
                </div>

                <!-- Overlay -->
                <div class="popup-overlay hidden" id="cookingOverlay" onclick="CookingModule.hideForm()"></div>

                <!-- Form -->
                <div class="popup-container hidden" id="cookingFormContainer" style="height: fit-content;">
                    <h2 id="plantFormTitle">Add New Plant</h2>
                    <form id="cookingForm">
                        <input type="hidden" id="cookingId">

                        <label>Dish Name:</label>
                        <input type="text" id="dishName" required>

                        <label>Cost:</label>
                        <input type="number" id="dishCost" required>

                        <label>Description:</label>
                        <textarea id="cookingDescription" rows="3" required></textarea>

                        <label for="dishImage"><i class="fas fa-upload"></i> Add Thumbnail</label>
                        <input type="file" id="dishImage" accept="image/*" style="display: none;">

                        <button type="submit" onclick="save()">Save Post</button>
                        <button type="button" onclick="CookingModule.hideForm()" class="cancel-button">Cancel</button>
                    </form>
                </div>
            </section>

            <!-- Contect Section -->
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
			                <th>Test</th>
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
			                <td><%=count %></td>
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


            <section id="feedback" class="section">
                <h1 style="margin-bottom: 10px;">User Feedbacks</h1>
                <div id="feedbackTableContainer"></div>
            </section>

            <section id="users" class="section">
                <h2>User Management</h2>
                <h1 style="text-align: start; padding-bottom: 10px;">Total Users: <span id="totalusers">0</span></h1>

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
                    <tbody id="userTableBody">
                    
                    </tbody>
                </table>
            </section>

            <section id="admins" class="section">
                <h2>admin List</h2>
                <h1 style="text-align: start; padding-bottom: 10px;">Total Admins: <span id="total-admins">0</span></h1>

                <table>
                    <thead>
                    <tr>
                        <th>No</th>
                        <th>Username</th>
                        <th>Email</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                    </thead>
                    <tbody id="adminTableBody">
                    <!-- JS inserts rows here -->
                    </tbody>
                </table>
            </section>

            <section id="settings" class="section">
                <h2>Account Settings</h2>
                <div class="setting" style="display: flex;">
                    <div class="setting-sidebar">
                        <div class="avatar" id="adminInitial">
                            <img id="adminAvatarImg" src="../images/profile.jpg" alt="Admin" style="display: none;" />
                            <span id="adminInitialText">AD</span>
                        </div>
                        <div class="name" id="adminUsername"></div>
                        <div class="email" id="adminEmail"></div>
                        <a href="#" onclick="toggleAddAdmin()"><i class="fas fa-user-plus"></i> Add New Admin</a>        
                        <!-- <a href="admin-dashboard.html"><i class="fas fa-home"></i> Home</a> -->
                        <a href="/login.html"><i class="fas fa-sign-out-alt"></i> Logout</a>
                    </div>

                    <div class="main-content">
                        <div id="profileSection">
                            <h2>Profile</h2>
                            <label>Select Image:</label>
                            <input type="file" id="adminImage" />
                            <label>Change Name:</label>
                            <input type="text" id="adminUsername" placeholder="Enter Admin Name" />
                            <label>Change Password:</label>
                            <input type="password" id="adminPassword" placeholder="Enter Password" />
                            <button onclick="updateAdminProfile()">Update</button>
                        </div>

                        <div id="addAdminSection">
                            <h2>Add New Admin</h2>
                            
                            <label>New Admin Username:</label>
                            <input type="text" id="newAdminUsername" placeholder="Enter username" />

                            <label>New Admin Email:</label>
                            <input type="email" id="newAdminEmail" placeholder="Enter email" />

                            <label>New Admin Password:</label>
                            <input type="password" id="newAdminPassword" placeholder="Enter password" />

                            <button onclick="addNewAdmin()">Add Admin</button>
                        </div>
                    </div>
                </div>
            </section>
        </main>
    </div>

    <script src="../js/admin-dashboard.js"></script>
    <script src="../js/admin-book.js"></script>
    <script src="../js/admin-business.js"></script>
    <script src="../js/admin-plant.js"></script>
    <script src="../js/admin-cooking.js"></script>

</body>
</html>

