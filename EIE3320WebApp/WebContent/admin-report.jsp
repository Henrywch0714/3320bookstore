<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="bookstore.Book" %>
<%@ page import="bookstore.Order" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Reports</title>
    <style>
        body { font-family: sans-serif; margin: 20px; background-color: #f4f6f9; }
        .container { max-width: 1200px; margin: 0 auto; }
        .card { background: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); margin-bottom: 30px; }
        h2 { text-align: center; color: #444; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 12px 15px; border-bottom: 1px solid #eee; text-align: left; }
        th { background-color: #007BFF; color: white; }
        .price-col { color: #28a745; font-weight: bold; }
        .no-data { text-align: center; padding: 30px; color: #888; }
    </style>
</head>
<body>

<div class="container">
    
    <!-- Section 1: Inventory Report -->
    <div class="card">
        <h2>Inventory Report</h2>
        <% List<Book> books = (List<Book>) request.getAttribute("bookList"); %>
        <table>
            <thead>
                <tr>
                    <th>ISBN</th>
                    <th>Title</th>
                    <th>Author</th>
                    <th>Price</th>
                    <th>Publisher</th>
                </tr>
            </thead>
            <tbody>
                <% if (books != null && !books.isEmpty()) {
                    for (Book b : books) { %>
                <tr>
                    <td><%= b.getIsbn() %></td>
                    <td><%= b.getTitle() %></td>
                    <td><%= b.getAuthor() %></td>
                    <td class="price-col">$<%= String.format("%.2f", b.getPrice()) %></td>
                    <td><%= b.getPublisher() %></td>
                </tr>
                <% } } else { %>
                <tr><td colspan="5" class="no-data">No books found.</td></tr>
                <% } %>
            </tbody>
        </table>
    </div>

    <!-- Section 2: Sales Report -->
    <div class="card">
        <h2>Sales Report</h2>
        <% List<Order> orders = (List<Order>) request.getAttribute("salesList"); %>
        <table>
            <thead>
                <tr>
                    <th>Order ID</th>
                    <th>User Name</th>
                    <th>Total Amount</th>
                    <th>Order Date</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <% if (orders != null && !orders.isEmpty()) {
                    for (Order o : orders) { %>
                <tr>
                    <td><%= o.getOrderId() %></td>
                    <!-- 这里修正为 getUsername() -->
                    <td><%= o.getUsername() %></td> 
                    <td class="price-col">$<%= String.format("%.2f", o.getTotalAmount()) %></td>
                    <td><%= o.getOrderDate() %></td>
                    <td><%= o.getStatus() %></td>
                </tr>
                <% } } else { %>
                <tr><td colspan="5" class="no-data">No sales records found.</td></tr>
                <% } %>
            </tbody>
        </table>
    </div>

</div>

</body>
</html>