<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page import="bookstore.*" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Date" %>
<html>
<head>
<title>Check Out</title>
<script type="text/javascript">
// When any of the text boxes is blank, display "Missing Name or Credit Card Number".
// If the input credit card number is not a number, display "Invalid Credit Card Number".
function validateCheckout() {
    var name = document.checkout.customerName.value.trim();
    var card = document.checkout.cardNumber.value.trim();

    if (name.length === 0 || card.length === 0) {
        alert("Missing Name or Credit Card Number");
        return false;
    }
    // digits only
    if (!/^\d+$/.test(card)) {
        alert("Invalid Credit Card Number");
        return false;
    }
    return true;
}
</script>
</head>
<body>

<%
    // Get the ShoppingCart object through the session attribute.
    ShoppingCart cart = (ShoppingCart) session.getAttribute("bookstore.cart");
    ArrayList<Book> items = (cart == null) ? null : cart.getBooks();

    // Compute the total price of all books in the shopping cart
    double total = 0.0;
    if (items != null) {
        for (Book b : items) {
            total += b.getPrice();
        }
    }
%>

<p>Your total purchase is: <%= String.format("%.1f", total) %></p>
<p>To purchase the item in your shopping cart, please provide us the following information:</p>

<form name="checkout" method="post" action="ReceiptServlet" onsubmit="return validateCheckout()">
  <b>Name:</b>
  <input type="text" name="customerName" size="20" value="WANG Chenghao"><br>
  <b>Credit Card Number:</b>
  <input type="text" name="cardNumber" size="20" value="23097577d"><br><br>

  <input type="submit" value="Submit Information"> &nbsp;&nbsp;
  <input type="button" value="Cancel" onclick="JavaScript:window.location='show-order.jsp';">
</form>

</body>
</html>