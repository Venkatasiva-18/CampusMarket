package studentmarketplace.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import studentmarketplace.util.DBUtil;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/ShopServlet")
public class ShopServlet extends HttpServlet {

    public static class Product {
        public int id;
        public String userName;
        public String userEmail;
        public String productName;
        public String description;
        public double price;
        public String auction;
        public String auctionTime;
        public String auctionPlace;
        public byte[] image;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Product> products = new ArrayList<>();

        // Step 1: Delete old products older than 2 days
        String deleteOldSQL = "DELETE FROM product WHERE created_at < NOW() - INTERVAL 2 DAY";

        // Step 2: Select remaining products (last 2 days only)
        String sql = "SELECT * FROM product " +
                     "WHERE created_at >= NOW() - INTERVAL 1 DAY " +
                     "ORDER BY id DESC";

        try (Connection conn = DBUtil.getConnection()) {

            // Just to confirm DB connection in logs
            try (Statement st = conn.createStatement();
                 ResultSet rs = st.executeQuery("SELECT DATABASE()")) {
                if (rs.next()) {
                    System.out.println("Connected DB: " + rs.getString(1));
                }
            }

            // Delete expired products
            try (PreparedStatement ps = conn.prepareStatement(deleteOldSQL)) {
                int deleted = ps.executeUpdate();
                System.out.println("Deleted old products: " + deleted);
            }

            // Fetch available products
            try (PreparedStatement ps = conn.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Product p = new Product();
                    p.id = rs.getInt("id");
                    p.userName = rs.getString("user_name");
                    p.userEmail = rs.getString("user_email");
                    p.productName = rs.getString("product_name");
                    p.description = rs.getString("description");
                    p.price = rs.getDouble("price");
                    p.auction = rs.getString("auction");
                    p.auctionTime = rs.getString("auction_time");
                    p.auctionPlace = rs.getString("auction_place");
                    p.image = rs.getBytes("image");
                    products.add(p);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        request.setAttribute("products", products);
        request.getRequestDispatcher("jsp_files/shop.jsp").forward(request, response);
    }
}
