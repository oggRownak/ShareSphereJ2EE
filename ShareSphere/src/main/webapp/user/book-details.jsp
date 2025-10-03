<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.Book" %>
<!DOCTYPE html>
<html lang="my">
<head>
    <meta charset="UTF-8">
    <title><%= (request.getAttribute("book") != null ? ((Book)request.getAttribute("book")).getName() : "Book Details") %></title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
   <%-- <link rel="stylesheet" href="<%= request.getContextPath() %>/css/index.css"> --%>
   <style>
   /* ===================== Book Details Page ===================== */
body{
background-color:#ccc;
}

/* Container Layout */
.detail-container {
	margin-right: 50px;
    flex-direction:row;
    gap: 30px;
    align-items: flex-start;
    justify-content:center;
    padding: 40px;
    height:fit-content;
    max-width: 900px;
    background-color: #fff;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
}

/* Book Image Section */
.detail-image {
    flex: 1 1 300px;
}

.detail-image .book-image {
    width: 300px;
    height: auto;
    border-radius: 12px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
    transition: transform 0.3s ease;
}

.detail-image .book-image:hover {
    transform: scale(1.03);
}

/* Buttons under image */
.detail-buttons {
    margin-top: 15px;
    display: flex;
    width:fit-content;
    flex-wrap: wrap;
    gap: 10px;
}

.detail-buttons a {
    padding: 10px 15px;
    border-radius: 8px;
    text-decoration: none;
    background: #22C55E;
    color: black;
    font-weight: 500;
    transition: all 0.3s ease;
    display: inline-block;
}

.detail-buttons a:hover {
    background: #16A34A;
    transform: scale(1.03);
    color: white;
}

/* Book Info Section */
.detail-info {
    flex: 2 1 500px;
    display: flex;
    flex-direction: column;
}

.detail-info h1 {
    font-size: 2rem;
    margin-bottom: 15px;
    color: #111827;
}
.detail-info .p {
    display: flex;          /* makes children in a flex row */
    flex-wrap: nowrap;      /* ensures items stay in one line */
    align-items: center;    /* vertically center items */
    gap: 10px;              /* optional spacing between items */
    color: #374151;
}
.detail-info p {
    width: 800px;
    white-space: pre-wrap;  /* preserve newlines and wrap text */
    word-wrap: break-word;
    margin-bottom: 15px;
    color: #374151;

    /* Scrollable fixed height */
    height: 200px;          /* fixed height */
    overflow-y: auto;       /* vertical scroll if content exceeds */
    padding-right: 10px;    /* to avoid text being hidden behind scrollbar */
}

/* Optional: style the scrollbar for modern look */
.detail-info p::-webkit-scrollbar {
    width: 8px;
}

.detail-info p::-webkit-scrollbar-thumb {
    background-color: #22C55E;
    border-radius: 4px;
}

.detail-info p::-webkit-scrollbar-track {
    background: #f1f1f1;
}


.detail-info strong {
    color: #111827;
    font-weight: 600;
}

.detail-info hr {
    border: none;
    border-top: 2px solid #22C55E;
    margin: 15px 0;
}

/* Back Button */
.btn-read-more {
    display: inline-block;
    margin-top: 20px;
    background: #3b82f6;
    color: white;
    padding: 12px 24px;
    border-radius: 8px;
    font-weight: 600;
    text-decoration: none;
    transition: all 0.3s ease;
}

.btn-read-more:hover {
    background: #2563eb;
    transform: translateY(-2px);
}

/* Back to Books Button at bottom */
#postDetailView .backButton {
    background: #22C55E;
    color: white;
    padding: 14px 32px;
    font-size: 1rem;
    font-weight: 600;
    border: none;
    border-radius: 12px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 14px rgba(0,0,0,0.1);
    margin-top: 30px;
}

#postDetailView .backButton:hover {
    background: #16A34A;
    transform: scale(1.03);
}

/* Responsive Adjustments */
@media (max-width: 900px) {
    .detail-container {
        flex-direction: column;
        padding: 20px;
        margin-top: 120px;
    }

    .detail-image .book-image {
        max-width: 100%;
    }

    .detail-buttons {
        flex-direction: column;
    }

    .detail-info .btn-read-more {
        width: fit-content;
    }
}
   
   </style>
</head>
<body>
<%
    Book book = (Book) request.getAttribute("book");
    if (book == null) {
%>
    <p style="color:red; text-align:center; margin-top:50px;">❌ Book not found.</p>
<%
    } else {
%>
    <div class="detail-container" style="display:flex; gap:30px; align-items:flex-start; padding: 40px; max-width:90%; margin:50px 5% 0 5%;">
        
        <!-- Book Image + Buttons -->
        <div class="detail-image" style="flex:1;">
            <% if (book.getImagePath() != null && !book.getImagePath().trim().isEmpty()) { %>
                <img src="<%= book.getImagePath() %>" alt="<%= book.getName() %>" class="book-image" style="max-width:100%; border-radius:10px;">
            <% } else { %>
                <img src="<%= request.getContextPath() %>/images/default-book.png" alt="No Image" class="book-image" style="max-width:100%; border-radius:10px;">
            <% } %>

            <div class="detail-buttons" style="margin-top:20px; display:flex; flex-direction:row; gap:12px;">
                <% if (book.getPdfPath() != null && !book.getPdfPath().trim().isEmpty()) { %>
                    <a href="<%= book.getPdfPath() %>" target="_blank" class="btn-read-more">📖 Read Book</a>
                    <a href="<%= book.getPdfPath() %>" download="<%= book.getName().replaceAll("\\s+", "_") %>.pdf" class="btn-read-more">📥 Download Book</a>
                <% } else { %>
                    <p style="color:gray;">No PDF available</p>
                <% } %>
            </div>
        </div>

        <!-- Book Info -->
        <div class="detail-info" style="flex:2;">
            <h1 style="margin-bottom:10px;"><%= book.getName() %></h1>
            <div class="p"><strong>Author:</strong>
                <span style="font-weight:bold; color:var(--primary-color)"><%= book.getAuthor() %></span>
            </div>
            <hr style="margin:15px 0;">
            <p><%= book.getDescription() %></p>
        </div>
        
    </div>
    <div style="margin-top:10px;">
       <a href="<%= request.getContextPath() %>/UserBookServlet" class="btn-read-more">← Back to Books</a>
   </div>
<%
    }
%>
</body>
</html>
