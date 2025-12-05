<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="bookstore.*" %>
<%
    request.setCharacterEncoding("UTF-8");

    String action = request.getParameter("action");
    BookDAO dao = new BookDAO();

    // 获取通用参数 (Add 和 Update 都需要这些)
    String isbn = request.getParameter("isbn");
    String title = request.getParameter("title");
    String author = request.getParameter("author");
    String publisher = request.getParameter("publisher");
    String copyright = request.getParameter("copyright");
    
    // 处理数字转换，防止空指针异常
    double price = 0.0;
    int edition = 1;
    try {
        if(request.getParameter("price") != null) price = Double.parseDouble(request.getParameter("price"));
        if(request.getParameter("edition") != null) edition = Integer.parseInt(request.getParameter("edition"));
    } catch (NumberFormatException e) {
        // 忽略错误，使用默认值
    }

    if ("add".equals(action)) {
        // --- 新增逻辑 ---
        Book book = new Book(isbn, author, title, price, edition, publisher, copyright);
        boolean success = dao.addBook(book);
        
        if (success) {
            response.sendRedirect("admin-dashboard.jsp");
        } else {
            out.println("Error: Could not add book. ISBN might already exist.");
            out.println("<br><a href='add-book.jsp'>Try Again</a>");
        }

    } else if ("update".equals(action)) {
        // --- 更新逻辑 ---
        Book book = new Book(isbn, author, title, price, edition, publisher, copyright);
        dao.updateBook(book);
        response.sendRedirect("admin-dashboard.jsp");

    } else if ("delete".equals(action)) {
        // --- 删除逻辑 ---
        if (isbn != null) {
            dao.deleteBook(isbn);
        }
        response.sendRedirect("admin-dashboard.jsp");
        
    } else {
        out.println("Unknown action.");
    }
%>