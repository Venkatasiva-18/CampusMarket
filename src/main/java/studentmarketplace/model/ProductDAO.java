package studentmarketplace.model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import studentmarketplace.util.DBUtil;

public class ProductDAO {

    public static List<Product> getAllProducts() {
        List<Product> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery("SELECT * FROM product")) {

            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getInt("id"));
                p.setUserName(rs.getString("userName"));
                p.setUserEmail(rs.getString("userEmail"));
                p.setProductName(rs.getString("productName"));
                p.setDescription(rs.getString("description"));
                p.setPrice(rs.getDouble("price"));
                p.setAuction(rs.getString("auction"));
                p.setAuctionTime(rs.getString("auctionTime"));
                p.setAuctionPlace(rs.getString("auctionPlace"));
                p.setImage(rs.getBytes("image"));
                list.add(p);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
