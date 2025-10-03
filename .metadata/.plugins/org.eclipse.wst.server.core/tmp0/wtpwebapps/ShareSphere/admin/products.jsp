	<%@ page import="java.util.List" %>
<%@ page import="dao.Product" %>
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
  <title>ShareSphere Domestic Products</title>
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
    #cookingForm label[for="dishImage"],
		#productForm label[for="productImage"],
		#gardenForm label[for="gardenImage"],
		#bookForm label[for="bookPDF"],
		#bookForm label[for="bookImage"] {
		  background-color: #007bff;
		  width: fit-content;
		  color: #fff;
		  padding: 10px 18px;
		  border-radius: 8px;
		  cursor: pointer;
		  font-size: 15px;
		  margin-bottom: 8px;
		  transition: background 0.2s, transform 0.2s;
		  align-items: center;
		  gap: 10px; /* spacing between icon and text */
		}
		
		#cookingForm label[for="dishImage"],
		#productForm label[for="productImage"],
		#gardenForm label[for="gardenImage"],
		#bookForm label[for="bookPDF"],
		#bookForm label[for="bookImage"]  i {
		    margin-right: 10px;
		    vertical-align: middle;
		}
		#cookingForm label[for="dishImage"]:hover,
		#productForm label[for="productImage"]:hover,
		#gardenForm label[for="gardenImage"]:hover,
		#bookForm label[for="bookPDF"]:hover,
		#bookForm label[for="bookImage"]:hover {
		  transform: scale(1.05);
		  background-color: #1d4ed8;
		}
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
      <section id="products" class="table">
        <h1 style="margin-top:20px;">Domestic Products Management</h1>

        <div class="count-text" style="margin-left:20px;">
          <h2>Total Product Posts: 
            <span id="totalProductsCount">
              <%= (request.getAttribute("products") != null ? ((List<Product>)request.getAttribute("products")).size() : 0) %>
            </span>
          </h2>
        </div>

        <div class="table-container" style="margin:0 20px;">
          <button type="button" onclick="ProductsModule.showForm()" style="margin-bottom: 10px;">Add New Product</button>
          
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
            <tbody>
              <%
                List<Product> products = (List<Product>) request.getAttribute("products");
                if (products != null && !products.isEmpty()) {
                  int i = 1;
                  for (Product product : products) {
              %>
              <tr>
                <td><%= i++ %></td>
                <td>
                  <% if (product.getImagePath() != null && !product.getImagePath().isEmpty()) { %>
                    <img src="<%= product.getImagePath() %>" alt="thumbnail">
                  <% } %>
                </td>
                <td><%= product.getName() %></td>
                <td><%= product.getCost() %></td>
                <td><%= product.getDescription() %></td>
                <td>
                  <form action="ProductServlet" method="get" style="display:inline;">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="id" value="<%= product.getId() %>">
                    <button type="submit" class="delete">Delete</button>
                  </form>
                  <a href="ProductServlet?action=edit&id=<%= product.getId() %>">
                    <button type="button" class="edit">Edit</button>
                  </a>
                </td>
              </tr>
              <% 
                  }
                } else { 
              %>
              <tr>
                <td colspan="6" style="text-align:center;">No products found.</td>
              </tr>
              <% } %>
            </tbody>
          </table>
        </div>

        <!-- Overlay -->
        <div class="popup-overlay hidden" id="productOverlay"></div>

        <!-- Form -->
        <div class="popup-container hidden" id="productFormContainer" style="height: fit-content;">
          <h2 id="productFormTitle">Add / Edit Product</h2>
          <form id="productForm"  class="productForm" action="<%=request.getContextPath()%>/ProductServlet" method="post" enctype="multipart/form-data">
            <input type="hidden" id="productId" name="id" value="<%= (request.getAttribute("editProduct") != null ? ((Product)request.getAttribute("editProduct")).getId() : "") %>">
            <input type="hidden" name="action" value="<%= (request.getAttribute("editProduct") != null ? "update" : "save") %>">

            <label>Product Name:</label>
            <input type="text" id="productName" name="name" required value="<%= (request.getAttribute("editProduct") != null ? ((Product)request.getAttribute("editProduct")).getName() : "") %>">

            <label>Cost:</label>
            <input type="number" id="productCost" name="cost" required value="<%= (request.getAttribute("editProduct") != null ? ((Product)request.getAttribute("editProduct")).getCost() : "") %>">

            <label>Description:</label>
            <textarea id="productDescription" name="description" rows="3" required><%= (request.getAttribute("editProduct") != null ? ((Product)request.getAttribute("editProduct")).getDescription() : "") %></textarea>

            <label for="productImage"><i class="fas fa-upload"></i> Add Thumbnail</label>
            <input type="file" id="productImage" name="image" accept="image/*" style="display: none;">

            <button type="submit">Save Product</button>
            <button type="button" onclick="ProductsModule.hideForm()" class="cancel-button">Cancel</button>
          </form>
        </div>

      </section>
    </main>

    <div style="margin-left:20px;">
      <button class="backBtn" style="margin-top: 20px; background-color:#22C55E;">
        <a style="text-decoration:none; color:white;" href="<%=request.getContextPath()%>/AdminDashboardServlet">Back</a>
      </button>
    </div>
  </div>

  <script>
    const ProductsModule = {
      showForm(editMode = false) {
        document.getElementById("productOverlay").classList.remove("hidden");
        document.getElementById("productFormContainer").classList.remove("hidden");

        if (!editMode) {
          document.getElementById("productFormTitle").textContent = "Add New Product";
          document.getElementById("productId").value = "";
          document.querySelector("input[name='action']").value = "save";
          document.getElementById("productName").value = "";
          document.getElementById("productCost").value = "";
          document.getElementById("productDescription").value = "";
        } else {
          document.getElementById("productFormTitle").textContent = "Edit Product";
          document.querySelector("input[name='action']").value = "update";
        }
      },
      hideForm() {
        document.getElementById("productOverlay").classList.add("hidden");
        document.getElementById("productFormContainer").classList.add("hidden");
      }
    };

    document.getElementById("productOverlay").addEventListener("click", () => {
      ProductsModule.hideForm();
    });

    window.addEventListener("DOMContentLoaded", () => {
      <% if (request.getAttribute("editProduct") != null) { %>
        ProductsModule.showForm(true);
      <% } %>
    });
  </script>
</body>
</html>
