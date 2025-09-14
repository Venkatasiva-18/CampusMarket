<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>About Us - Student Marketplace</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/about.css"> <!-- separate CSS for About page -->
</head>
<body>
    <!-- Header -->
    <jsp:include page="header.jsp" />

    <main class="about-container">
        <section class="about-intro">
            <h2>Welcome to Student Marketplace</h2>
            <p>
                Student Marketplace is a platform where students can buy, sell, and participate in auctions for products.
                Our goal is to make the student community self-sufficient and provide a safe, secure, and easy-to-use platform.
            </p>
        </section>

        <section class="about-team">
            <h2>Our Team</h2>
            <div class="team-cards">
                <div class="team-card">
                    <img src="../images/team1.jpg" alt="Team Member 1">
                    <h3>Venkatasiva Ragala</h3>
                    <p>Founder & Developer</p>
                </div>
                
               
            </div>
        </section>

        <section class="about-contact">
            <h2>Contact Us</h2>
            <p>Email: venkatasivaragala@gmail.com</p>
            <p>Phone: +91 63045 30613</p>
        </section>
    </main>

    <!-- Footer -->
    <jsp:include page="footer.jsp" />
</body>
</html>
