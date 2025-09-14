<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Student Marketplace</title>
    <!-- Login form specific CSS -->
    <link rel="stylesheet" href="css/login.css">
</head>
<body>
    <!-- Include Header -->
    <jsp:include page="header.jsp" />

    <main>
        <form class="login-form" action="${pageContext.request.contextPath}/LoginServlet" method="post">


            <fieldset>
                <legend>Login</legend>

                <label for="email">Email:</label>
                <input type="email" id="email" name="email" placeholder="Enter your email" required><br>
                <br>

                <label for="password">Password:</label>
                <input type="password" id="password" name="password" placeholder="Enter your password" required><br>
                <br>
                <br>

                <button type="submit">Login</button>

                <p class="form-footer">
                    Don't have an account? <a href="register.jsp">Register here</a>
                </p>
            </fieldset>
        </form>
    </main>

    <!-- Include Footer -->
    <jsp:include page="footer.jsp" />
</body>
</html>
