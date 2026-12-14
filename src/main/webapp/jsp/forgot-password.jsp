
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Forgot Password | TastUp</title>

    <link rel="stylesheet"
        href="<%=request.getContextPath()%>/css/style.css">

    <link rel="stylesheet"
        href="<%=request.getContextPath()%>/css/site-shell.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link
        href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap"
        rel="stylesheet">
</head>

<body class="signin-page">

    <%@ include file="/jsp/includes/site-header.jspf" %>

    <main class="signin-main">

        <div class="container signin-container">

            <!-- LEFT VISUAL SECTION -->
            <section class="signin-visual">

                <span class="eyebrow">ACCOUNT RECOVERY</span>

                <h1>
                    Let's get you <span>back to TastUp.</span>
                </h1>

                <p>
                    Forgot your password? Don't worry.
                    We'll help you securely recover your account.
                </p>

                <div class="signin-visual-image">
                    <img
                        src="https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=900"
                        alt="Delicious food served on a dining table">
                </div>

                <div class="signin-benefits">
                    <div>
                        <span>✓</span> Secure account recovery
                    </div>

                    <div>
                        <span>✓</span> Email OTP verification
                    </div>

                    <div>
                        <span>✓</span> Create a new password
                    </div>
                </div>

            </section>

            <!-- FORGOT PASSWORD FORM -->
            <section class="signin-form-section">

                <div class="signin-card">

                    <div class="signin-heading">

                        <span class="eyebrow">TASTUP ACCOUNT</span>

                        <h2>Forgot your password?</h2>

                        <p>
                            Enter your registered email address
                            to receive a password reset OTP.
                        </p>

                    </div>

                    <!-- STATUS MESSAGES -->
                    <%
                        String submitted = request.getParameter("submitted");
                        String error = request.getParameter("error");

                        if ("true".equals(submitted)) {
                    %>
                        <p class="recovery-message success" role="status">
                            If the email is registered, an OTP has been sent.
                        </p>
                    <%
                        } else if ("email_failed".equals(error)) {
                    %>
                        <p class="recovery-message error" role="alert">
                            Unable to send OTP. Please try again later.
                        </p>
                    <%
                        } else if ("expired".equals(error)) {
                    %>
                        <p class="recovery-message error" role="alert">
                            The previous OTP expired. Please request a new OTP.
                        </p>
                    <%
                        }
                    %>

                    <!-- EMAIL FORM -->
                    <form action="<%=request.getContextPath()%>/forgot-password"
                        method="post"
                        class="signin-form">

                        <div class="form-group">

                            <label for="email">Email Address</label>

                            <input type="email"
                                id="email"
                                name="email"
                                placeholder="Enter your registered email"
                                autocomplete="email"
                                required>

                        </div>

                        <button type="submit"
                            class="btn btn-primary signin-submit">

                            Send OTP →

                        </button>

                    </form>

                    <!-- BACK TO SIGN IN -->
                    <div class="signin-switch">

                        Remember your password?

                        <a href="<%=request.getContextPath()%>/jsp/signin.jsp">
                            Sign In
                        </a>

                    </div>

                    <div class="signin-divider">
                        <span>OR</span>
                    </div>

                    <div class="signin-home-link">

                        <a href="<%=request.getContextPath()%>/home">
                            ← Back to Home
                        </a>

                    </div>

                </div>

            </section>

        </div>

    </main>

    <%@ include file="/jsp/includes/site-footer.jspf" %>

</body>
</html>
