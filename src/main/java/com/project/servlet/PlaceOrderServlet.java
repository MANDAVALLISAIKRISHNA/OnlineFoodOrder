package com.project.servlet;

import com.project.model.CartItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.List;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Oracle DB connection details
    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:ORCL";
    private static final String DB_USERNAME = "Scott";
    private static final String DB_PASSWORD = "tiger";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp?error=empty");
            return;
        }

        Connection conn = null;
        PreparedStatement orderStmt = null;
        PreparedStatement orderItemStmt = null;
        ResultSet rs = null;

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            conn = DriverManager.getConnection(DB_URL, DB_USERNAME, DB_PASSWORD);
            conn.setAutoCommit(false); // start transaction

            // Calculate grand total
            double grandTotal = 0;
            for (CartItem ci : cart) {
                grandTotal += ci.getTotalPrice();
            }

            // 1️⃣ Insert into ORDERS (trigger will generate order_id)
            String orderSql = "INSERT INTO orders(user_id, total_amount) VALUES(?, ?)";
            orderStmt = conn.prepareStatement(orderSql, new String[]{"order_id"});

            Integer userId = (Integer) session.getAttribute("userId");
            if (userId == null) userId = 0; // guest user id = 0

            orderStmt.setInt(1, userId);
            orderStmt.setDouble(2, grandTotal);
            orderStmt.executeUpdate();

            // Retrieve generated order_id from trigger
            rs = orderStmt.getGeneratedKeys();
            int orderId = 0;
            if (rs.next()) {
                orderId = rs.getInt(1);
            }

            // 2️⃣ Insert items into ORDER_ITEMS (trigger will generate id)
            String orderItemSql = "INSERT INTO order_items(order_id, item_id, item_name, price, quantity) VALUES(?, ?, ?, ?, ?)";
            orderItemStmt = conn.prepareStatement(orderItemSql);

            for (CartItem ci : cart) {
                orderItemStmt.setInt(1, orderId);
                orderItemStmt.setInt(2, ci.getItemId());
                orderItemStmt.setString(3, ci.getItemName());
                orderItemStmt.setDouble(4, ci.getPrice());
                orderItemStmt.setInt(5, ci.getQuantity());
                orderItemStmt.addBatch();
            }

            orderItemStmt.executeBatch();

            // Commit transaction
            conn.commit();

            // Clear session cart
            session.removeAttribute("cart");

            // Redirect to confirmation page
            response.sendRedirect("orderConfirmation.jsp?orderId=" + orderId);

        } catch (Exception e) {
            e.printStackTrace();
            try { if (conn != null) conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            response.getWriter().println("Order placement failed: " + e.getMessage());
        } finally {
            try {
                if (rs != null) rs.close();
                if (orderStmt != null) orderStmt.close();
                if (orderItemStmt != null) orderItemStmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) { e.printStackTrace(); }
        }
    }
}
