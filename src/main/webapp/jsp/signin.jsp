
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Sign In | TastUp</title>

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

    <!-- MAIN CONTENT -->
    <main class="signin-main">

        <div class="container signin-container">

            <!-- LEFT VISUAL SECTION -->
            <section class="signin-visual">

                <span class="eyebrow">WELCOME BACK</span>

                <h1>
                    Your next favorite meal <span>is waiting.</span>
                </h1>

                <p>
                    Sign in to browse restaurants, place an order,
                    and check your order history.
                </p>

                <div class="signin-visual-image">
                    <img
                        src="https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=900"
                        alt="Delicious food served on a dining table">
                </div>

                <div class="signin-benefits">
                    <div>
                        <span>✓</span> Explore restaurant menus
                    </div>

                    <div>
                        <span>✓</span> Review your order status
                    </div>

                    <div>
                        <span>✓</span> Keep your account details together
                    </div>
                </div>

            </section>

            <!-- SIGN IN FORM -->
            <section class="signin-form-section">

                <div class="signin-card">

                    <div class="signin-heading">

                        <span class="eyebrow">YOUR TASTUP ACCOUNT</span>

                        <h2>Good to see you again.</h2>

                        <p>Enter your details to sign in.</p>

                    </div>

                    <!-- PASSWORD RESET SUCCESS MESSAGE -->
                    <%
                        if ("success".equals(request.getParameter("reset"))) {
                    %>
                        <p class="auth-status-success" role="status">
                            Password reset successfully.
                            Please sign in with your new password.
                        </p>
                    <%
                        }
                    %>

                    <!-- SIGN IN FORM -->
                    <form action="<%=request.getContextPath()%>/login"
                        method="post"
                        class="signin-form">

                        <!-- EMAIL -->
                        <div class="form-group">

                            <label for="email">Email Address</label>

                            <input type="email"
                                id="email"
                                name="email"
                                placeholder="Enter your email address"
                                autocomplete="email"
                                required>

                        </div>

                        <!-- PASSWORD -->
                        <div class="form-group">

                            <label for="password">Password</label>

                            <input type="password"
                                id="password"
                                name="password"
                                placeholder="Enter your password"
                                autocomplete="current-password"
                                required>

                        </div>

                        <!-- REMEMBER AND FORGOT PASSWORD -->
                        <div class="signin-options">

                            <label class="remember-me">

                                <input type="checkbox" name="rememberMe">

                                Remember me

                            </label>

                            <a href="<%=request.getContextPath()%>/jsp/forgot-password.jsp"
                                class="forgot-password">
                                Forgot Password?
                            </a>

                        </div>

                        <!-- SUBMIT BUTTON -->
                        <button type="submit"
                            class="btn btn-primary signin-submit">

                            Sign In →

                        </button>

                    </form>

                    <!-- SIGNUP LINK -->
                    <div class="signin-switch">

                        Don't have an account?

                        <a href="<%=request.getContextPath()%>/jsp/signup.jsp">
                            Create Account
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
