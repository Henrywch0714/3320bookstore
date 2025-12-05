package bookstore;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp; 
import java.util.ArrayList;
import java.util.List;
import java.util.Date;

public class OrderDAO {

    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY order_date DESC"; 
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String orderId = rs.getString("order_id");
                String username = rs.getString("username");
                Date orderDate = rs.getTimestamp("order_date");
                double totalAmount = rs.getDouble("total_amount");
                String status = rs.getString("status");
                list.add(new Order(orderId, username, orderDate, totalAmount, status));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

  
    public boolean insertOrder(Order order) {
       
        String sql = "INSERT INTO orders (order_id, username, total_amount, order_date, status) VALUES (?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, order.getOrderId());
            ps.setString(2, order.getUsername());
            ps.setDouble(3, order.getTotalAmount());
        
            ps.setTimestamp(4, new Timestamp(order.getOrderDate().getTime()));
            ps.setString(5, order.getStatus());
            
            int rows = ps.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}