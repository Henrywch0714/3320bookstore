package bookstore;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet implementation class OrderServlet
 */
@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public OrderServlet() {
        super();
    }

	@SuppressWarnings("unchecked")
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String url = "/show-order.jsp";
		ShoppingCart cart;
		ArrayList<Book> books;

		// Get the session object; if the user attempts to access directly, send to SearchBook.html
		HttpSession session = request.getSession(false);
		if (session == null) {
			RequestDispatcher rd = request.getRequestDispatcher("/SearchBook.html");
			rd.forward(request, response);
			return;
		}

		// selected index from BookInfo.jsp
		String idxParam = request.getParameter("selectedBook");
		// Also need the search results list in session
		books = (ArrayList<Book>) session.getAttribute("foundBooks");

		// If no selected index or no books list, this is likely a direct access
		if (idxParam == null || books == null) {
			RequestDispatcher rd = request.getRequestDispatcher("/SearchBook.html");
			rd.forward(request, response);
			return;
		}

		// Get or create shopping cart in session
		cart = (ShoppingCart) session.getAttribute("bookstore.cart");
		if (cart == null) {
			cart = new ShoppingCart();
			session.setAttribute("bookstore.cart", cart);
		}

		// Parse selected index and add to cart if valid
		try {
			int index = Integer.parseInt(idxParam);
			if (index >= 0 && index < books.size()) {
				Book selected = books.get(index);
				cart.addBook(selected);
			}
		} catch (NumberFormatException ignore) {
			// ignore invalid index; simply show current cart
		}

		// Ensure cart stays in session
		session.setAttribute("bookstore.cart", cart);

		// Forward to show-order.jsp
		RequestDispatcher rd = request.getRequestDispatcher(url);
		rd.forward(request, response);
	}
}