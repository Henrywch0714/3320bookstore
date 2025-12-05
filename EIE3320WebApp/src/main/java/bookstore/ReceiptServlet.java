package bookstore;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Date;
import java.util.UUID;   

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ReceiptServlet")
public class ReceiptServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ReceiptServlet() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

       
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("SearchBook.html");
            return;
        }

        ShoppingCart cart = (ShoppingCart) session.getAttribute("bookstore.cart");
        if (cart == null) {
            response.sendRedirect("SearchBook.html");
            return;
        }

        
        String name = request.getParameter("customerName");
        String card = request.getParameter("cardNumber");

        
        double total = cart.getTotalPrice();

        
        User currentUser = (User) session.getAttribute("currentUser");
        String username = (currentUser != null) ? currentUser.getUsername() : "guest";
   
        String orderId = UUID.randomUUID().toString();

    
        String status = "COMPLETED";


        Order order = new Order(orderId, username, new Date(), total, status);


        OrderDAO orderDAO = new OrderDAO();
        boolean saved = orderDAO.insertOrder(order);

        if (!saved) {
     
            out.println("<p style='color:red;'>Warning: Failed to save order to database. Please contact admin.</p>");
        }

     
        out.println("<html><head><title>Receipt</title></head><body>");
        out.println("<h2 align='center'>Thank you for your order!</h2>");
        out.println("<p align='center'>Order received at: " + new Date() + "</p>");
        out.println("<hr/>");
        
        out.println("<h3>Customer Information:</h3>");
        out.println("Name: " + name + "<br/>");
        out.println("Card Number: ****-****-****-" + (card.length() > 4 ? card.substring(card.length() - 4) : card) + "<br/>");
        
        out.println("<h3>Order Details:</h3>");
      
        out.println("<p>Order ID: " + orderId + "</p>");

        out.println("<table border='1'>");
        out.println("<tr><th>Title</th><th>Price</th></tr>");
        
        ArrayList<Book> books = cart.getBooks();
        for(Book b : books) {
            out.println("<tr>");
            out.println("<td>" + b.getTitle() + "</td>");
            out.println("<td>" + String.format("%.1f", b.getPrice()) + "</td>");
            out.println("</tr>");
        }
        out.println("<tr><td><b>Total</b></td><td><b>" + String.format("%.1f", total) + "</b></td></tr>");
        out.println("</table>");

        out.println("<br/><br/>");
        out.println("<center><a href='student-dashboard.jsp'>Back to Home</a></center>");
        
        out.println("</body></html>");


        session.removeAttribute("bookstore.cart");
    }
}