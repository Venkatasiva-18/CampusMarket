<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, studentmarketplace.util.DBUtil, java.util.Base64, java.time.LocalDateTime, java.time.format.DateTimeFormatter, java.time.ZoneId, java.time.Duration" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Shop - Student Marketplace</title>
    <link rel="stylesheet" href="css/product.css">
</head>
<body>
  <%
    // Disable caching so back button won’t reopen old session pages
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setDateHeader("Expires", 0); // Proxies

    // Check session
    if (session == null || session.getAttribute("userEmail") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
    <jsp:include page="header.jsp" />

    <main>
        <h2>Shop Products</h2>
        <div class="product-container">
            <%
                try (Connection conn = DBUtil.getConnection()) {

                    // 1️⃣ Delete products older than 2 days
                    String deleteSQL = "DELETE FROM product WHERE auction_time IS NOT NULL AND auction_time < NOW() - INTERVAL 2 DAY";
                    try (PreparedStatement deleteStmt = conn.prepareStatement(deleteSQL)) {
                        deleteStmt.executeUpdate();
                    }

                    // 2️⃣ Fetch remaining products
                    String fetchSQL = "SELECT * FROM product ORDER BY id DESC";
                    try (PreparedStatement ps = conn.prepareStatement(fetchSQL);
                         ResultSet rs = ps.executeQuery()) {

                        boolean hasProducts = false;
                        while (rs.next()) {
                            hasProducts = true;

                            String userName = rs.getString("user_name");
                            String userEmail = rs.getString("user_email");
                            String productName = rs.getString("product_name");
                            String description = rs.getString("description");
                            double price = rs.getDouble("price");
                            String auction = rs.getString("auction");
                            String auctionTime = rs.getString("auction_time");
                            String auctionPlace = rs.getString("auction_place");

                            byte[] imageBytes = rs.getBytes("image");
                            String imageBase64 = null;
                            if (imageBytes != null && imageBytes.length > 0) {
                                imageBase64 = Base64.getEncoder().encodeToString(imageBytes);
                            }
            %>
            <div class="product-card">
                <% if (imageBase64 != null) { %>
                    <img src="data:image/jpeg;base64,<%=imageBase64%>" alt="<%=productName%>">
                <% } %>
                <h3><%=productName%></h3>
                <p><strong>Price:</strong> ₹<%=price%></p>
                <p><strong>Description:</strong> <%=description%></p>
                <p><strong>Seller:</strong> <%=userName%> (<%=userEmail%>)</p>
                <% if ("yes".equalsIgnoreCase(auction)) { %>
                    <p><strong>Auction Time:</strong> <%=auctionTime%></p>
                    <p><strong>Auction Place:</strong> <%=auctionPlace%></p>
                <% } %>
            </div>
            <%
                        }

                        if (!hasProducts) {
            %>
                <p>No products available yet.</p>
            <%
                        }

                    }

                } catch (Exception e) {
                    out.println("Database error: " + e.getMessage());
                    e.printStackTrace();
                }
            %>
        </div>
    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>
