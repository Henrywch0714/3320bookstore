<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="bookstore.User" %>
<%
    User user = (User) session.getAttribute("currentUser");
    // Allow guest access or check role if needed
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Advanced Search</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .search-box { background: #f9f9f9; padding: 20px; border: 1px solid #ddd; max-width: 500px; margin: 0 auto; border-radius: 8px; }
        label { display: block; margin-top: 10px; font-weight: bold; }
        input[type="text"], input[type="number"] { width: 100%; padding: 8px; margin-top: 5px; box-sizing: border-box; }
        .btn-group { margin-top: 20px; text-align: center; }
        button { padding: 10px 20px; background-color: #007bff; color: white; border: none; cursor: pointer; border-radius: 4px; }
        button:hover { background-color: #0056b3; }
        .nav { text-align: center; margin-bottom: 20px; }
    </style>
</head>
<body>

    <div class="nav">
        <% if (user != null && "student".equals(user.getRole())) { %>
            <a href="student-dashboard.jsp">Back to Dashboard</a>
        <% } else { %>
            <a href="SearchBook.html">Back to Home</a>
        <% } %>
    </div>

    <div class="search-box">
        <h2 style="text-align:center;">Advanced Book Search</h2>
        <form action="QueryServlet" method="get">
            
            <label>Title contains:</label>
            <input type="text" name="title" placeholder="e.g. Java Programming">

            <label>Author contains:</label>
            <input type="text" name="author" placeholder="e.g. Smith">

            <label>Publisher contains:</label>
            <input type="text" name="publisher" placeholder="e.g. Pearson">

            <label>Price Range ($):</label>
            <div style="display: flex; gap: 10px;">
                <input type="number" name="minPrice" placeholder="Min" step="0.01">
                <input type="number" name="maxPrice" placeholder="Max" step="0.01">
            </div>

            <div class="btn-group">
                <button type="submit">Search</button>
            </div>
        </form>
    </div>

</body>
</html>