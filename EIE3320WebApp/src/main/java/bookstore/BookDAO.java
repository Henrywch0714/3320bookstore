package bookstore;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookDAO {


    public List<Book> getAllBooks() {
        List<Book> bookList = new ArrayList<>();
        String sql = "SELECT * FROM bookinfo";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                bookList.add(mapResultSetToBook(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookList;
    }

  
    public Book getBookByIsbn(String isbn) {
        Book book = null;
        String sql = "SELECT * FROM bookinfo WHERE ISBN = ?";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, isbn);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    book = mapResultSetToBook(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return book;
    }


    public boolean updateBook(Book book) {
        String sql = "UPDATE bookinfo SET Title=?, Author=?, EditionNumber=?, Publisher=?, Copyright=?, Price=? WHERE ISBN=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, book.getTitle());
            stmt.setString(2, book.getAuthor());
            stmt.setInt(3, book.getEdition());
            stmt.setString(4, book.getPublisher());
            stmt.setString(5, book.getCopyright());
            stmt.setDouble(6, book.getPrice());
            stmt.setString(7, book.getIsbn()); // Where

            int rows = stmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }


    public boolean deleteBook(String isbn) {
        String sql = "DELETE FROM bookinfo WHERE ISBN = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, isbn);
            int rows = stmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean addBook(Book book) {
        String sql = "INSERT INTO bookinfo (ISBN, Title, Author, EditionNumber, Publisher, Copyright, Price) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, book.getIsbn());
            stmt.setString(2, book.getTitle());
            stmt.setString(3, book.getAuthor());
            stmt.setInt(4, book.getEdition());
            stmt.setString(5, book.getPublisher());
            stmt.setString(6, book.getCopyright());
            stmt.setDouble(7, book.getPrice());

            int rows = stmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        
            return false;
        }
    }

    public List<Book> searchBooks(String title, String author, String publisher, Double minPrice, Double maxPrice) {
        List<Book> bookList = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM bookinfo WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (title != null && !title.trim().isEmpty()) {
            sql.append(" AND Title LIKE ?");
            params.add("%" + title.trim() + "%");
        }
        if (author != null && !author.trim().isEmpty()) {
            sql.append(" AND Author LIKE ?");
            params.add("%" + author.trim() + "%");
        }
        if (publisher != null && !publisher.trim().isEmpty()) {
            sql.append(" AND Publisher LIKE ?");
            params.add("%" + publisher.trim() + "%");
        }
        if (minPrice != null) {
            sql.append(" AND Price >= ?");
            params.add(minPrice);
        }
        if (maxPrice != null) {
            sql.append(" AND Price <= ?");
            params.add(maxPrice);
        }

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                stmt.setObject(i + 1, params.get(i));
            }

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    bookList.add(mapResultSetToBook(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookList;
    }

  
    private Book mapResultSetToBook(ResultSet rs) throws SQLException {
        Book book = new Book();
        book.setIsbn(rs.getString("ISBN"));
        book.setTitle(rs.getString("Title"));
        book.setAuthor(rs.getString("Author"));
        book.setEdition(rs.getInt("EditionNumber"));
        book.setPublisher(rs.getString("Publisher"));
        book.setCopyright(rs.getString("Copyright"));
        book.setPrice(rs.getDouble("Price"));
        return book;
    }
    public static class InventoryReport {
        public int totalBooks;
        public double totalValue;
        public double avgPrice;
        public String mostExpensiveBook;
    }

    public InventoryReport getInventoryReport() {
        InventoryReport report = new InventoryReport();
        String sql = "SELECT COUNT(*) as cnt, SUM(Price) as totalVal, AVG(Price) as avgVal, " +
                     "(SELECT Title FROM bookinfo ORDER BY Price DESC LIMIT 1) as maxTitle " +
                     "FROM bookinfo";

        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                report.totalBooks = rs.getInt("cnt");
                report.totalValue = rs.getDouble("totalVal");
                report.avgPrice = rs.getDouble("avgVal");
                report.mostExpensiveBook = rs.getString("maxTitle");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return report;
    }
    
}