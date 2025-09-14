package studentmarketplace.controller;

import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import studentmarketplace.util.DBUtil;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/AddProductServlet")
@MultipartConfig(maxFileSize = 16177215)
public class AddProductServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) {
        try {
            String userName = (String) request.getSession().getAttribute("userName");
            String userEmail = (String) request.getSession().getAttribute("userEmail");
            String productName = request.getParameter("productName");
            String description = request.getParameter("description");
            String price = request.getParameter("price");
            String auction = request.getParameter("auction");
            String auctionTime = request.getParameter("auctionTime");
            String auctionPlace = request.getParameter("auctionPlace");

            Part filePart = request.getPart("image");
            InputStream imageInputStream = null;
            if (filePart != null && filePart.getSize() > 0) {
                imageInputStream = filePart.getInputStream();
            }

            String sql = "INSERT INTO product (user_name, user_email, product_name, description, price, auction, auction_time, auction_place, image) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, userName);
                ps.setString(2, userEmail);
                ps.setString(3, productName);
                ps.setString(4, description);
                ps.setDouble(5, Double.parseDouble(price));
                ps.setString(6, auction);

                if ("yes".equals(auction)) {
                    ps.setString(7, auctionTime);
                    ps.setString(8, auctionPlace);
                } else {
                    ps.setString(7, null);
                    ps.setString(8, null);
                }

                if (imageInputStream != null) {
                    ps.setBlob(9, imageInputStream);
                } else {
                    ps.setNull(9, java.sql.Types.BLOB);
                }

                ps.executeUpdate();
                response.sendRedirect("jsp files/index.jsp");

            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
