package com.project.servlet;

import com.project.model.MenuItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/MenuServlet")
public class MenuServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:ORCL";
    private static final String DB_USERNAME = "Scott";
    private static final String DB_PASSWORD = "tiger";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<MenuItem> menuList = new ArrayList<>();

        String search = request.getParameter("search");
        String sort = request.getParameter("sort");

        // ----------- FIXED FIRST LOAD LOGIC -------------
        boolean firstLoad =
                (search == null || search.trim().isEmpty()) &&
                (sort == null || sort.trim().isEmpty());
        // -------------------------------------------------

        String sql = "SELECT item_id, item_name, price FROM menu WHERE 1=1";

        // Apply search ONLY if not first load
        if (!firstLoad && search != null && !search.trim().isEmpty()) {
            sql += " AND LOWER(item_name) LIKE ?";
        }

        // Apply sort ONLY if not first load
        if (!firstLoad && "asc".equalsIgnoreCase(sort)) {
            sql += " ORDER BY price ASC";
        } else if (!firstLoad && "desc".equalsIgnoreCase(sort)) {
            sql += " ORDER BY price DESC";
        }

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");

            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USERNAME, DB_PASSWORD);
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                if (!firstLoad && search != null && !search.trim().isEmpty()) {
                    ps.setString(1, "%" + search.toLowerCase() + "%");
                }

                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    menuList.add(new MenuItem(
                            rs.getInt("item_id"),
                            rs.getString("item_name"),
                            rs.getDouble("price")
                    ));
                }

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("menuList", menuList);
        request.setAttribute("search", search);
        request.setAttribute("sort", sort);

        request.getRequestDispatcher("menu.jsp").forward(request, response);
    }
}