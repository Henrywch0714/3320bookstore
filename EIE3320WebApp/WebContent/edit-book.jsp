<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="bookstore.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Book</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="number"] { width: 100%; padding: 8px; max-width: 400px; }
        button { padding: 10px 20px; background-color: #28a745; color: white; border: none; cursor: pointer; }
        button:hover { background-color: #218838; }
        .back-link { display: block; margin-bottom: 20px; }
    </style>
</head>
<body>

    <a href="admin-dashboard.jsp" class="back-link">&larr; Back to Dashboard</a>

    <h2>Edit Book Details</h2>

    <%
        // 获取 URL 参数中的 ISBN
        String isbn = request.getParameter("isbn");
        Book book = null;
        if (isbn != null) {
            BookDAO dao = new BookDAO();
            book = dao.getBookByIsbn(isbn);
        }

        if (book != null) {
    %>
        <form action="book-action.jsp" method="post">
            <!-- 隐藏域：告诉处理页面我们要执行 update 操作 -->
            <input type="hidden" name="action" value="update">
            
            <!-- ISBN 通常作为主键不建议修改，设为 readonly -->
            <div class="form-group">
                <label>ISBN (Cannot be changed):</label>
                <input type="text" name="isbn" value="<%= book.getIsbn() %>" readonly style="background-color: #e9ecef;">
            </div>

            <div class="form-group">
                <label>Title:</label>
                <input type="text" name="title" value="<%= book.getTitle() %>" required>
            </div>

            <div class="form-group">
                <label>Author:</label>
                <input type="text" name="author" value="<%= book.getAuthor() %>" required>
            </div>

            <div class="form-group">
                <label>Price:</label>
                <input type="number" step="0.01" name="price" value="<%= book.getPrice() %>" required>
            </div>

            <div class="form-group">
                <label>Edition:</label>
                <input type="number" name="edition" value="<%= book.getEdition() %>" required>
            </div>

            <div class="form-group">
                <label>Publisher:</label>
                <input type="text" name="publisher" value="<%= book.getPublisher() %>">
            </div>

            <div class="form-group">
                <label>Copyright:</label>
                <input type="text" name="copyright" value="<%= book.getCopyright() %>">
            </div>

            <button type="submit">Save Changes</button>
        </form>
    <%
        } else {
    %>
        <p style="color:red;">Error: Book not found or ISBN missing.</p>
    <%
        }
    %>

</body>
</html>