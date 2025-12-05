<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Date" %>
<%@ page import="bookstore.*" %>
<html>
<head>
<title>Book Info.</title>
</head>
<body>

<%
    // Retrieve search result list from session
    ArrayList<Book> books = (ArrayList<Book>) session.getAttribute("foundBooks");
    int numBooks = (books == null) ? 0 : books.size();
%>

<center>The time now is: <%= new Date() %></center>
<br/>

<% if (numBooks == 0) { %>
    <center>No result.</center>
<% } else { %>
<table align="center" border="1">
  <tr>
    <th>ISBN</th>
    <th>Title</th>
    <th>Author</th>
    <th>Edition Number</th>
    <th>Publisher</th>
    <th>Copyright</th>
    <th></th>
  </tr>

  <% for (int i = 0; i < numBooks; i++) {
         // one row per book
         Book b = books.get(i);
  %>
    <tr>
      <td><%= b.getIsbn() %></td>
      <td><%= b.getTitle() %></td>
      <td><%= b.getAuthor() %></td>
      <td><%= b.getEdition() %></td>
      <td><%= b.getPublisher() %></td>
      <td><%= b.getCopyright() %></td>
      <td><a href="OrderServlet?selectedBook=<%= i %>">Add to Cart</a></td> <!-- send index -->
    </tr>
  <% } %>
</table>
<% } %>

<br/>
<center><a href="student-dashboard.jsp">Home</a></center>

</body>
</html>