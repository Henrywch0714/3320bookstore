<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="bookstore.*" %>
<%
    // 安全检查
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !"admin".equals(currentUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    String action = request.getParameter("action");
    UserDAO userDAO = new UserDAO();

    if ("add".equals(action)) {
        String uName = request.getParameter("username");
        String uPass = request.getParameter("password");
        String uRole = request.getParameter("role");
        
        User newUser = new User(uName, uPass, uRole);
        boolean success = userDAO.addUser(newUser);
        
        if (!success) {
            // 简单处理：如果失败（如用户名重复），打印错误
            out.println("<script>alert('Error: Username already exists!'); location.href='manage-users.jsp';</script>");
        } else {
            response.sendRedirect("manage-users.jsp");
        }

    } else if ("delete".equals(action)) {
        String uName = request.getParameter("username");
        // 双重检查：不能删除自己
        if (uName != null && !uName.equals(currentUser.getUsername())) {
            userDAO.deleteUser(uName);
        }
        response.sendRedirect("manage-users.jsp");
    }
%>