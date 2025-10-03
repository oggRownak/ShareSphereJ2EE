<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.Cooking" %>
<!DOCTYPE html>
<html lang="my">
<head>
    <meta charset="UTF-8">
    <title><%= (request.getAttribute("cooking") != null ? ((Cooking)request.getAttribute("cooking")).getName() : "Cooking Details") %></title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/index.css">
    <style>
    body { 
    font-family:time new roman;"
        background-color: #ccc; 
    }
    .detail-container {
        display: flex;
        flex-direction: column;
        gap: 30px;
        align-items: flex-start;
        justify-content: center;
        padding: 40px;
        width: 80%;
        background-color: #fff;
        border-radius: 12px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        margin: 50px auto;
    }
    .detail-image { 
        flex: 1 1 300px; 
    }
    .detail-image .cooking-image {
        margin:20px 30% 20px 40%;
        width: 600px;
        height: 400px;
        border-radius: 12px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.1);
        transition: transform 0.3s ease;
        object-fit: cover;
    }
    .detail-image .cooking-image:hover { 
        transform: scale(1.03); 
    }
    .detail-info { 
        width:100%;
        flex: 2 1 100px; 
        display: flex; 
        flex-direction: column; 
    }
    .detail-info h1 { 
        font-size: 1.5rem; 
        margin-bottom: 15px; 
        color: #111827; 
    }
    .detail-info p {
        width: 100%;
        white-space: pre-wrap;
        word-wrap: break-word;
        margin-bottom: 5px;
        color: #374151;
        height: fit-content;
        overflow-y: auto;
        padding-right: 10px;
    }
    hr {
        width:100%;
    }
    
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
    @media (max-width: 900px) {
        .detail-container { 
            flex-direction: column; 
            padding: 20px; 
            margin-top: 120px; 
        }
        .detail-image .cooking-image { 
            max-width: 100%; 
            height: auto;
        }
    }
</style>
</head>
<body>
<%
    Cooking cooking = (Cooking) request.getAttribute("cooking");
    if (cooking == null) {
%>
    <p style="color:red; text-align:center; margin-top:50px;">❌ Cooking post not found.</p>
<%
    } else {
%>
    <div class="detail-container">
        <!-- Cooking Image -->
        <div class="detail-image">
            <% if (cooking.getImagePath() != null && !cooking.getImagePath().trim().isEmpty()) { %>
                <img src="<%= request.getContextPath() %>/<%= cooking.getImagePath() %>" alt="<%= cooking.getName() %>" class="cooking-image">
            <% } else { %>
                <img src="<%= request.getContextPath() %>/images/default-cooking.png" alt="No Image" class="cooking-image">
            <% } %>
        </div>

        <!-- Cooking Info -->
        <div class="detail-info">
            <h1><%= cooking.getName() %></h1>
            <p><strong>Estimated Cost (ခန့်မှန်းကုန်ကျစရိတ်): </strong> <span style="color: #22C55E; font-weight:bold;"><%= cooking.getCost() %></span> ks</p>
            <hr>
            <p><%= cooking.getDescription() %></p>
        </div>
    </div>

    <div style="margin-top:10px; text-align:left; padding:0 0 50px 50px;">
        <a href="<%= request.getContextPath() %>/UserCookingServlet" class="btn-read-more">← Back to Cooking</a>
    </div>
<%
    }
%>
</body>
</html>
