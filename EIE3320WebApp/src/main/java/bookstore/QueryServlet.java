package bookstore;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/QueryServlet")
public class QueryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public QueryServlet() {
        super();
    }

    // Changed to doGet to support URL sharing/bookmarks, but works with doPost too if form uses POST
    protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(true);
        BookDAO dao = new BookDAO();
        
        // 1. Retrieve all possible parameters
        String isbn = request.getParameter("isbn");
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String publisher = request.getParameter("publisher");
        String minPriceStr = request.getParameter("minPrice");
        String maxPriceStr = request.getParameter("maxPrice");

        List<Book> foundBooks;

        // 2. Logic: If ISBN is provided, it takes precedence (Exact Match)
        if (isbn != null && !isbn.trim().isEmpty()) {
            Book b = dao.getBookByIsbn(isbn.trim());
            foundBooks = new java.util.ArrayList<>();
            if (b != null) {
                foundBooks.add(b);
            }
        } else {
            // 3. Parse numbers safely
            Double minPrice = null;
            Double maxPrice = null;
            try {
                if (minPriceStr != null && !minPriceStr.isEmpty()) minPrice = Double.parseDouble(minPriceStr);
                if (maxPriceStr != null && !maxPriceStr.isEmpty()) maxPrice = Double.parseDouble(maxPriceStr);
            } catch (NumberFormatException e) {
                // Ignore invalid number format
            }

            // 4. Perform Advanced Search
            foundBooks = dao.searchBooks(title, author, publisher, minPrice, maxPrice);
        }

        // 5. Store results in Session (as expected by BookInfo.jsp)
        session.setAttribute("foundBooks", foundBooks);
        
        RequestDispatcher rd = request.getRequestDispatcher("/BookInfo.jsp");
        rd.forward(request, response);
    }
}