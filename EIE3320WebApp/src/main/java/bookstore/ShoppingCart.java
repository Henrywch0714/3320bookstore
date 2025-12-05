package bookstore;

import java.util.ArrayList;

public class ShoppingCart extends ArrayList<Book> {
    private static final long serialVersionUID = 1L;

    public ShoppingCart() {
        super();
    }

    
    public void addBook(Book book) {
        if (book != null) {
            this.add(book);
        }
    }

 
    public Book getBook(int i) {
        if (i >= 0 && i < this.size()) {
            return this.get(i);
        }
        return null;
    }

    public double getTotalPrice() {
        double total = 0.0;
        for (Book b : this) {
            if (b != null) total += b.getPrice();
        }
        return total;
    }

    public ArrayList<Book> getBooks() {
        return this;
    }
}