<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page import="bookstore.*" %>
<html>
<head>
<title>Remove All Items</title>
</head>
<body>

<%
    // 获取购物车对象
    ShoppingCart cart = (ShoppingCart) session.getAttribute("bookstore.cart");
    
    // 如果购物车存在，直接清空
    if (cart != null) {
        cart.clear(); 
        // 因为 ShoppingCart 是引用类型，clear() 后 session 里的对象也会变空，
        // 所以不需要再次 setAttribute，但写了也没错。
    }

    // 使用重定向跳转回 show-order.jsp，这样浏览器地址栏会更新
    response.sendRedirect("show-order.jsp");
%>

</body>
</html>