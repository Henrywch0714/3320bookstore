<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add New Book</title>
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

    <h2>Add New Book</h2>

    <form action="book-action.jsp" method="post">
        <!-- 隐藏域：告诉 Controller 我们要执行 add 操作 -->
        <input type="hidden" name="action" value="add">
        
        <div class="form-group">
            <label>ISBN:</label>
            <input type="text" name="isbn" required placeholder="e.g. 978-3-16-148410-0">
        </div>

        <div class="form-group">
            <label>Title:</label>
            <input type="text" name="title" required placeholder="Enter book title">
        </div>

        <div class="form-group">
            <label>Author:</label>
            <input type="text" name="author" required placeholder="Enter author name">
        </div>

        <div class="form-group">
            <label>Price:</label>
            <input type="number" step="0.01" name="price" required placeholder="0.00">
        </div>

        <div class="form-group">
            <label>Edition:</label>
            <input type="number" name="edition" required value="1">
        </div>

        <div class="form-group">
            <label>Publisher:</label>
            <input type="text" name="publisher" placeholder="Publisher name">
        </div>

        <div class="form-group">
            <label>Copyright:</label>
            <input type="text" name="copyright" placeholder="e.g. 2023">
        </div>

        <button type="submit">Add Book</button>
    </form>

</body>
</html>