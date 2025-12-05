package bookstore;

import java.util.Date;

public class Order {
    private String orderId;
    private String username;
    private Date orderDate;
    private double totalAmount;
    private String status;

    public Order(String orderId, String username, Date orderDate, double totalAmount, String status) {
        this.orderId = orderId;
        this.username = username;
        this.orderDate = orderDate;
        this.totalAmount = totalAmount;
        this.status = status;
    }

    // Getters
    public String getOrderId() { return orderId; }
    public String getUsername() { return username; }
    public Date getOrderDate() { return orderDate; }
    public double getTotalAmount() { return totalAmount; }
    public String getStatus() { return status; }
}