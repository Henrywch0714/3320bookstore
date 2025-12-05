package bookstore;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import bookstore.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    
   
	private static final String DB_URL = "jdbc:mysql://localhost:3306/books?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USER = "guest";
    private static final String DB_PASS = "guest";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String userIn = request.getParameter("username");
        String passIn = request.getParameter("password");
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
                
                String sql = "SELECT * FROM users WHERE username = ? AND password = ?";
                PreparedStatement stmt = conn.prepareStatement(sql);
                stmt.setString(1, userIn);
                stmt.setString(2, passIn);
                
                ResultSet rs = stmt.executeQuery();
                
                if (rs.next()) {
                    
                    String role = rs.getString("role");
                    User user = new User(userIn, passIn, role);
                    
                   
                    HttpSession session = request.getSession();
                    session.setAttribute("currentUser", user);
                   
                    if ("admin".equals(role)) {
                        response.sendRedirect("admin-dashboard.jsp");
                    } else {
                        response.sendRedirect("student-dashboard.jsp");
                    }
                    
                } else {
                 
                    request.setAttribute("errorMessage", "Invalid username or password!");
                    RequestDispatcher dispatcher = request.getRequestDispatcher("login.jsp");
                    dispatcher.forward(request, response);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.println("Database connection error: " + e.getMessage());
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
       
        response.sendRedirect("login.jsp");
    }
}
