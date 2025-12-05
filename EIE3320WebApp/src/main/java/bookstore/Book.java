package bookstore;

import java.io.Serializable;

public class Book implements Serializable {
    private static final long serialVersionUID = 1L;

    private String isbn;
    private String author;
    private String title;
    private double price;
    private int edition; 
    private String publisher;
    private String copyright;

    
    public Book() {
    }

 
    public Book(String isbn, String author, String title, double price,
                int edition, String publisher, String copyright) {
        this.isbn = isbn;
        this.author = author;
        this.title = title;
        this.price = price;
        this.edition = edition;
        this.publisher = publisher;
        this.copyright = copyright;
    }

    // Getters
    public String getIsbn() { return isbn; }
    public String getAuthor() { return author; }
    public String getTitle() { return title; }
    public double getPrice() { return price; }
    public int getEdition() { return edition; }
    public String getPublisher() { return publisher; }
    public String getCopyright() { return copyright; }

    // Setter
    public void setIsbn(String isbn) { this.isbn = isbn; }
    
    public void setAuthor(String author) { this.author = author; } 
    
    public void setTitle(String title) { this.title = title; }
    
    public void setPrice(double price) { this.price = price; }
    
    public void setEdition(int edition) { this.edition = edition; } 
    
    public void setPublisher(String publisher) { this.publisher = publisher; }
    
    public void setCopyright(String copyright) { this.copyright = copyright; } 

    @Override
    public String toString() {
        return "Book{isbn='" + isbn + "', title='" + title + "', author='" + author +
               "', price=" + price + ", edition=" + edition +
               ", publisher='" + publisher + "', copyright='" + copyright + "'}";
    }
}