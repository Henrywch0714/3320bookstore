<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, bookstore.*" %>
<%
    // --- 安全检查：确保只有 Admin 能访问 ---
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !"admin".equals(currentUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    UserDAO userDAO = new UserDAO();
    List<User> listUsers = userDAO.listAllUsers();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Users</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 10px; border: 1px solid #ddd; text-align: left; }
        th { background-color: #f4f4f4; }
        .header { display: flex; justify-content: space-between; align-items: center; }
        .btn-danger { color: white; background-color: #dc3545; padding: 5px 10px; text-decoration: none; border-radius: 3px; }
        .form-container { background: #f9f9f9; padding: 15px; border: 1px solid #ddd; margin-top: 20px; }
        input, select { padding: 5px; margin-right: 10px; }
        button { padding: 6px 12px; cursor: pointer; }
    </style>
</head>
<body>

    <div class="header">
        <h2>User Management</h2>
        <a href="admin-dashboard.jsp">Back to Dashboard</a>
    </div>

    <!-- 用户列表 -->
    <table>
        <thead>
            <tr>
                <th>Username</th>
                <th>Role</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <% for (User u : listUsers) { %>
            <tr>
                <td><%= u.getUsername() %></td>
                <td><%= u.getRole() %></td>
                <td>
                    <!-- 防止删除自己 -->
                    <% if (!u.getUsername().equals(currentUser.getUsername())) { %>
                        <a href="user-action.jsp?action=delete&username=<%= u.getUsername() %>" 
                           class="btn-danger" onclick="return confirm('Delete this user?');">Delete</a>
                    <% } else { %>
                        <span style="color:gray;">(Current)</span>
                    <% } %>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>

    <!-- 添加新用户表单 -->
    <div class="form-container">
        <h3>Add New User</h3>
        <form action="user-action.jsp" method="post">
            <input type="hidden" name="action" value="add">
            
            <label>Username:</label>
            <input type="text" name="username" required placeholder="e.g. student3">
            
            <label>Password:</label>
            <input type="text" name="password" required placeholder="password">
            
            <label>Role:</label>
            <select name="role">
                <option value="student">Student</option>
                <option value="admin">Admin</option>
            </select>
            
            <button type="submit">Create User</button>
        </form>
    </div>

</body>
</html>