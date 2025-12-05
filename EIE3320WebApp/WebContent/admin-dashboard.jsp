<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, bookstore.*" %>
<%
    // --- 1. 安全检查 (Security Check) ---
    // 从 Session 获取当前用户
    User user = (User) session.getAttribute("currentUser");
    
    // 如果用户未登录，或者角色不是 admin，重定向到登录页
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return; // 停止执行后续代码
    }

    // --- 2. 获取书籍数据 ---
    BookDAO dao = new BookDAO();
    // 修正点：这里使用 getAllBooks() 以匹配您的 BookDAO 定义
    List<Book> listBook = dao.getAllBooks();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        h1 { color: #333; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 10px; border: 1px solid #ddd; text-align: left; }
        th { background-color: #f4f4f4; }
        .action-link { margin-right: 10px; text-decoration: none; color: #007bff; }
        .action-link.delete { color: #dc3545; }
        
        /* 顶部导航栏样式 */
        .top-bar { display: flex; justify-content: space-between; align-items: center; background-color: #333; color: white; padding: 10px 20px; border-radius: 5px; }
        .top-bar span { font-weight: bold; }
        .logout-btn { background-color: #dc3545; color: white; padding: 5px 10px; text-decoration: none; border-radius: 3px; font-size: 0.9em; }
        
        .toolbar { margin: 20px 0; }
        .btn { padding: 10px 15px; text-decoration: none; border-radius: 5px; font-weight: bold; color: white; display: inline-block; }
        .btn-green { background-color: #28a745; }
        .btn-blue { background-color: #007bff; margin-left: 10px; }
    </style>
</head>
<body>

    <!-- 顶部栏：显示欢迎信息和登出 -->
    <div class="top-bar">
        <span>Welcome, Admin (<%= user.getUsername() %>)</span>
        <a href="logout" class="logout-btn">Logout</a>
    </div>

    <h1>Bookstore Management System</h1>

    <!-- 工具栏：新增书籍 & 管理用户 -->
    

    <!-- 书籍列表 -->
    <table>
        <thead>
            <tr>
                <th>ISBN</th>
                <th>Title</th>
                <th>Author</th>
                <th>Price</th>
                <th>Edition</th>
                <th>Publisher</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <% for (Book book : listBook) { %>
            <tr>
                <td><%= book.getIsbn() %></td>
                <td><%= book.getTitle() %></td>
                <td><%= book.getAuthor() %></td>
                <td>$<%= book.getPrice() %></td>
                <td><%= book.getEdition() %></td>
                <td><%= book.getPublisher() %></td>
                <td>
                    <a href="edit-book.jsp?isbn=<%= book.getIsbn() %>" class="action-link">Edit</a>
                    <a href="book-action.jsp?action=delete&isbn=<%= book.getIsbn() %>" 
                       class="action-link delete" 
                       onclick="return confirm('Are you sure you want to delete this book?');">Delete</a>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
	<!-- In the .toolbar div -->
<div class="toolbar">
    <a href="add-book.jsp" class="btn btn-green">+ Add New Book</a>
    <a href="manage-users.jsp" class="btn btn-blue">Manage Users</a>
    <a href="AdminReportServlet" class="btn" style="background-color: #6f42c1; margin-left: 10px;">View Reports</a> <!-- NEW LINK -->
</div>
</body>
</html>