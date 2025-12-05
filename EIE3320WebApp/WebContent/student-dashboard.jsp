<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="bookstore.User" %>
<%
    // 权限检查
    User user = (User) session.getAttribute("currentUser");
    if (user == null || !"student".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard</title>
    <style>body { font-family: sans-serif; padding: 20px; } .nav { margin-bottom: 20px; }</style>
</head>
<body>
    <h1>Welcome, Student <%= user.getUsername() %>!</h1>
    
    <!-- 修正后的导航栏 -->
    <div class="nav">
        <!-- 修正路径：指向 SearchBook.html -->
        <a href="SearchBook.html">Browse Books</a> | 
        <!-- 这是一个新功能，文件存在 -->
        <a href="advanced-search.jsp">Advanced Search</a> | 
        <!-- 修正路径：指向 show-order.jsp -->
        <a href="show-order.jsp">View Cart</a> | 
        <!-- 确保 OrderServlet 处理 /viewcart 路径，或者改为对应的 JSP -->
        <a href="logout" style="color: red;">Logout</a>
    </div>
    
    <hr>
    
    <p>Quick Search:</p>
    <form action="QueryServlet" method="get">
        Search Books: <input type="text" name="author" placeholder="Enter author name"> 
        <input type="submit" value="Search">
    </form>

</body>
</html>