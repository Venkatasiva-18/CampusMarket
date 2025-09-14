<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Product - Student Marketplace</title>
    <link rel="stylesheet" href="css/addProduct.css">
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
        <%
            if (session.getAttribute("userEmail") == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            String userName = (String) session.getAttribute("userName");
            String userEmail = (String) session.getAttribute("userEmail");
        %>

        <form class="add-product-form" action="<%=request.getContextPath()%>/AddProductServlet"
 method="post" enctype="multipart/form-data">
            <fieldset>
                <legend>Add a Product</legend>

                <label>Name:</label>
                <input type="text" name="userName" value="<%= userName %>" readonly><br>

                <label>Email:</label>
                <input type="email" name="userEmail" value="<%= userEmail %>" readonly><br>

                <label>Product Name:</label>
                <input type="text" name="productName" placeholder="Enter product name" required><br>

                <label>Description:</label>
                <textarea name="description" placeholder="Enter description" rows="4" required></textarea><br>

                <label>Price:</label>
                <input type="number" name="price" placeholder="Enter price" required><br>

                <label>Participate in Auction?</label>
                <select name="auction" id="auctionSelect">
                    <option value="no">No</option>
                    <option value="yes">Yes</option>
                </select><br>

                <div id="auctionDetails" style="display:none;">
                    <label>Auction Time:</label>
                    <input type="datetime-local" name="auctionTime"><br>

                    <label>Auction Place:</label>
                    <input type="text" name="auctionPlace" placeholder="Enter auction place"><br>
                </div>

                <label>Product Image:</label>
                <input type="file" name="image" accept="image/*" required><br>

                <button type="submit">Add Product</button>
            </fieldset>
        </form>
    </main>

    <jsp:include page="footer.jsp" />

    <script>
        const auctionSelect = document.getElementById('auctionSelect');
        const auctionDetails = document.getElementById('auctionDetails');

        auctionSelect.addEventListener('change', function() {
            if(this.value === 'yes') {
                auctionDetails.style.display = 'block';
            } else {
                auctionDetails.style.display = 'none';
            }
        });
    </script>
</body>
</html>
