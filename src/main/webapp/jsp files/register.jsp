<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<jsp:include page="header.jsp" />

<link rel="stylesheet" href="css/register.css">


<form class="register-form" action="${pageContext.request.contextPath}/RegisterServlet" method="post">

    <h2>Student Registration</h2>

    <fieldset>
        <legend>Personal Information</legend>

        <label for="name">Full Name</label>
        <input type="text" id="name" name="name" placeholder="Enter your full name" required><br>

        <label for="email">Email</label>
        <input type="email" id="email" name="email" placeholder="Enter your email" required><br>

        <label for="phone">Phone Number</label>
        <input type="text" id="phone" name="phone" placeholder="Enter your phone number" required><br>
    </fieldset>

    <fieldset>
        <legend>Account Information</legend>

        <label for="password">Password</label>
        <input type="password" id="password" name="password" placeholder="Enter your password" required><br>

        <label for="confirm_password">Confirm Password</label>
        <input type="password" id="confirm_password" name="confirm_password" placeholder="Confirm your password" required><br>
    </fieldset>

    <button type="submit">Register</button>

    <div class="form-footer">
        Already have an account? <a href="login.jsp">Login here</a>
    </div>
</form>

<jsp:include page="footer.jsp" />
