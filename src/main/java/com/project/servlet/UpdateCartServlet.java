package com.project.servlet;

import com.project.model.CartItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/UpdateCartServlet")
public class UpdateCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart != null) {
            for (CartItem ci : cart) {
                String paramName = "quantity_" + ci.getItemId();
                String quantityStr = request.getParameter(paramName);
                if (quantityStr != null) {
                    int quantity = Integer.parseInt(quantityStr);
                    if (quantity > 0) {
                        ci.setQuantity(quantity);
                    }
                }
            }
        }

        session.setAttribute("cart", cart); // Save back to session
        response.sendRedirect("cart.jsp");
    }
}
