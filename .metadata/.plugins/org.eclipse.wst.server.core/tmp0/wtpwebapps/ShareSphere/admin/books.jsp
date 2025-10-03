<%@ page import="java.util.List" %>
<%@ page import="dao.Book" %>   <!-- ✅ Import the Book model -->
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
    <title>ShareSphere Books Page</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">

    <style>
        .hidden { display: none; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 10px; border: 1px solid #ccc; text-align:center; }
        img { width: 60px; height:auto; border-radius: 4px; }
        button { padding: 8px 14px; border:none; border-radius:4px; cursor:pointer; }
        button.edit { background:#28a745; color:white; }
        button.delete { background:#dc3545; color:white; }
        button.edit:hover { background:#0c8137; transform:scale(1.03); }
        button.delete:hover { background:#7c0f1a; transform:scale(1.03); }
        /* Main container */
.mainContent {
    padding: 20px;
    overflow: hidden; /* Prevents main content from scrolling outside */
}

/* Table container with scroll */
.table-container {
    max-height: 500px;   /* adjust height as you need */
    overflow-y: auto;    /* vertical scroll */
    overflow-x: auto;    /* horizontal scroll if needed */
    border: 1px solid #ddd;
    border-radius: 8px;
}

/* Table styling */
.table-container table {
    width: 100%;
    border-collapse: collapse;
}

.table-container th, 
.table-container td {
    padding: 10px;
    border: 1px solid #ddd;
    text-align: left;
}

/* Keep table header fixed */
.table-container thead th {
    position: sticky;
    top: 0;
    z-index: 2;
}
        
    </style>
</head>
<body>
    <div class="main-container" id="dashboard-container">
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

        <main id="mainContent" class="mainContent">
            <section id="books" class="table">
                <h1 style="margin-top:20px;">Books Management</h1>

                <div class="count-text" style="margin-left:20px;">
                    <h2>Total Books Posts: 
                        <span id="totalBooksCount">
                            <%= (request.getAttribute("books") != null ? ((List<Book>)request.getAttribute("books")).size() : 0) %>
                        </span>
                    </h2>
                </div>

                <div class="table-container" style="margin:0 20px;">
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
                        <tbody>
                            <%
                                List<Book> books = (List<Book>) request.getAttribute("books");
                                if (books != null && !books.isEmpty()) {
                                    int i = 1;
                                    for (Book book : books) {
                            %>
                            <tr>
                                <td><%= i++ %></td>
                                <td>
                                    <% if (book.getImagePath() != null && !book.getImagePath().isEmpty()) { %>
                                        <img src="<%= book.getImagePath() %>" alt="thumbnail">
                                    <% } %>
                                </td>
                                <td><%= book.getName() %></td>
                                <td><%= book.getAuthor() %></td>
                                <td><%= book.getDescription() %></td>
                                <td>
                                    <% if (book.getPdfPath() != null && !book.getPdfPath().isEmpty()) { %>
                                        <a href="<%= book.getPdfPath() %>" target="_blank">View PDF</a>
                                    <% } else { %>
                                        N/A
                                    <% } %>
                                </td>
                                <td>
                                    <form action="BookServlet" method="get" style="display:inline;">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="id" value="<%= book.getId() %>">
                                        <button type="submit" class="delete">Delete</button>
                                    </form>
                                    <a href="BookServlet?action=edit&id=<%= book.getId() %>">
                                        <button type="button" class="edit">Edit</button>
                                    </a>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="7" style="text-align:center;">No books found.</td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>

                <!-- Overlay -->
                <div class="popup-overlay hidden" id="bookOverlay"></div>

                <!-- Form -->
                <div class="popup-container hidden" id="bookFormContainer" style="height: fit-content;">
                    <h2 id="bookFormTitle">Add / Edit Book</h2>
                    <form id="bookForm" action="<%=request.getContextPath()%>/BookServlet" method="post" enctype="multipart/form-data">
                        <input type="hidden" id="bookId" name="id" value="<%= (request.getAttribute("editBook") != null ? ((Book)request.getAttribute("editBook")).getId() : "") %>">
                        <input type="hidden" name="action" id="formAction" value="<%= (request.getAttribute("editBook") != null ? "update" : "save") %>">

                        <label>Book Name:</label>
                        <input type="text" id="bookName" name="name" required value="<%= (request.getAttribute("editBook") != null ? ((Book)request.getAttribute("editBook")).getName() : "") %>">

                        <label>Author:</label>
                        <input type="text" id="bookAuthor" name="author" required value="<%= (request.getAttribute("editBook") != null ? ((Book)request.getAttribute("editBook")).getAuthor() : "") %>">

                        <label>Description:</label>
                        <textarea id="bookDescription" name="description" rows="3" required><%= (request.getAttribute("editBook") != null ? ((Book)request.getAttribute("editBook")).getDescription() : "") %></textarea>

                        <label for="bookImage"><i class="fas fa-upload"></i> Add Thumbnail</label>
                        <input type="file" id="bookImage" name="image" accept="image/*" style="display: none;">

                        <label for="bookPDF"><i class="fas fa-upload"></i> Add Book PDF</label>
                        <input type="file" id="bookPDF" name="pdf" accept="application/pdf" style="display: none;">

                        <button type="submit">Save Book</button>
                        <button type="button" onclick="BooksModule.hideForm()" class="cancel-button">Cancel</button>
                    </form>
                </div>

            </section>
        </main>
        <div class="" style="margin-left: 20px;">
            <button class="backBtn" style="margin-top: 20px; background-color:#22C55E;">
                <a style="text-decoration:none; color:white;" href="<%=request.getContextPath()%>/AdminDashboardServlet">Back</a>
            </button>
        </div>
    </div>

    <script>
        const BooksModule = {
            showForm(editMode = false) {
                document.getElementById("bookOverlay").classList.remove("hidden");
                document.getElementById("bookFormContainer").classList.remove("hidden");

                if (!editMode) {
                    document.getElementById("bookFormTitle").textContent = "Add New Book";
                    document.getElementById("bookId").value = "";
                    document.getElementById("formAction").value = "save";
                    document.getElementById("bookName").value = "";
                    document.getElementById("bookAuthor").value = "";
                    document.getElementById("bookDescription").value = "";
                } else {
                    document.getElementById("bookFormTitle").textContent = "Edit Book";
                    document.getElementById("formAction").value = "update";
                }
            },

            hideForm() {
                document.getElementById("bookOverlay").classList.add("hidden");
                document.getElementById("bookFormContainer").classList.add("hidden");
            }
        };

        document.getElementById("bookOverlay").addEventListener("click", () => {
            BooksModule.hideForm();
        });

        window.addEventListener("DOMContentLoaded", () => {
            <% if (request.getAttribute("editBook") != null) { %>
                BooksModule.showForm(true);
            <% } %>
        });
    </script>
</body>
</html>
