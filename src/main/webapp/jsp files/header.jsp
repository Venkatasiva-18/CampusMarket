
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Campus Market</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
 	
 	 

    <header>
  
    <h1>CampusMarket</h1>
    <nav class="navbar">
        <a class="btn" href="index.jsp">Home</a>
        <% 
            String userEmail = (String) session.getAttribute("userEmail");
            if(userEmail != null) { 
        %>
            <a class="btn" href="addProduct.jsp">Add Product</a>
            <a class="btn"  href="shop.jsp">Shop</a>
            <a class="btn" href="${pageContext.request.contextPath}/LogoutServlet">Logout</a>

        <% } else { %>
            <a class="btn" href="login.jsp">Login</a>
            <a class="btn" href="register.jsp">Register</a>
        <% } %>
        <a class="btn" href="about.jsp">About</a>
        
    </nav>
</header>
 



    <main>
