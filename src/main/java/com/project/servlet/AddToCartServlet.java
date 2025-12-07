package com.project.servlet;

import com.project.model.CartItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get item details from form
        String itemIdStr = request.getParameter("itemId");
        String itemName = request.getParameter("itemName");
        String priceStr = request.getParameter("price");

        // Validate parameters
        if (itemIdStr == null || itemName == null || priceStr == null) {
            response.sendRedirect("menu.jsp?error=InvalidItem");
            return;
        }

        int itemId = Integer.parseInt(itemIdStr);
        double price = Double.parseDouble(priceStr);

        // Get or create cart in session
        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();

        // Check if item already in cart
        boolean found = false;
        for (CartItem ci : cart) {
            if (ci.getItemId() == itemId) {
                ci.setQuantity(ci.getQuantity() + 1);
                found = true;
                break;
            }
        }

        // If not found, add as new item
        if (!found) {
            cart.add(new CartItem(itemId, itemName, price, 1));
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("cart.jsp"); // Redirect to cart page
    }
}
