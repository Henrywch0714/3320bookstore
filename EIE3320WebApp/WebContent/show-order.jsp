<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page import="bookstore.*" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Date" %>
<html>
<head>
<title>Show Order</title>
</head>
<body>

<center>The time now is: <%= new Date() %></center>
<br/>

<%
    // Get the shopping cart object. From the cart object, get the number of books
    ShoppingCart cart = (ShoppingCart) session.getAttribute("bookstore.cart");
    ArrayList<Book> cartBooks = (cart == null) ? null : cart.getBooks();
    int numBooks = (cartBooks == null) ? 0 : cartBooks.size();

    double total = 0.0;
    if (cartBooks != null) {
        for (Book b : cartBooks) {
            total += b.getPrice();
        }
    }
%>

<p style="text-align: center;">
    You have <%= numBooks %> item(s) in your shopping cart <br>
</p>

<% if (numBooks > 0) { %>
<table align="center" border="1">
  <tr>
    <th></th>
    <th>Title</th>
    <th>Price</th>
  </tr>

  <% for (int i = 0; i < numBooks; i++) {
         Book b = cartBooks.get(i);
  %>
  <tr>
    <td><%= (i + 1) %></td>
    <!-- Get the title and price of the i-th book in the shopping cart -->
    <td><%= b.getTitle() %></td>
    <td><%= String.format("%.1f", b.getPrice()) %></td>
  </tr>
  <% } %>
  <tr>
    <td></td>
    <td>Total:</td>
    <!-- Get the total price -->
    <td><%= String.format("%.1f", total) %></td>
  </tr>
</table>
<% } %>

<br/>
<center>
  <input type="button" value="Back" onclick="JavaScript:window.location='BookInfo.jsp';">
  <input type="button" value="Check Out" onclick="JavaScript:window.location='check-out.jsp';"> &nbsp;&nbsp;
  <input type="button" value="Remove All" onclick="JavaScript:window.location='remove-all.jsp';">
</center>

</body>
</html>