
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Create Account | TastUp</title>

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

<body class="auth-page">

	<%@ include file="/jsp/includes/site-header.jspf"%>


	<!-- ================= MAIN ================= -->

	<main class="auth-main">

		<div class="container auth-container">

			<!-- ================= LEFT CONTENT ================= -->

			<section class="auth-visual">

				<span class="eyebrow">WELCOME TO TASTUP</span>

				<h1>
					Make room for <span>something delicious.</span>
				</h1>

				<p>Create an account to explore restaurant menus and keep your
					order details together.</p>

				<div class="auth-visual-image">

					<img
						src="https://images.unsplash.com/photo-1547592180-85f173990554?w=900"
						alt="A delicious freshly prepared meal">

				</div>

				<div class="auth-benefits">

					<div>
						<span>✓</span> Explore restaurants and menus
					</div>

					<div>
						<span>✓</span> Review your order history
					</div>

					<div>
						<span>✓</span> Manage your account details
					</div>

				</div>

			</section>


			<!-- ================= SIGNUP FORM ================= -->

			<section class="auth-form-section">

				<div class="auth-card">

					<div class="auth-heading">

						<span class="eyebrow">GET STARTED</span>

						<h2>Create your account</h2>

						<p>Fill in your details to start exploring.</p>

					</div>


					<form action="<%=contextPath%>/signupServlet" method="post"
						class="auth-form" onsubmit="return validatePassword()">


						<!-- Full Name -->

						<div class="form-group">

							<label for="name">Full Name</label> <input type="text" id="name"
								name="name" placeholder="Enter your full name"
								autocomplete="name" required>

						</div>


						<!-- Email -->

						<div class="form-group">

							<label for="email">Email Address</label> <input type="email"
								id="email" name="email" placeholder="example@email.com"
								autocomplete="email" required>

						</div>


						<!-- Phone -->

						<div class="form-group">

							<label for="phone">Phone Number</label> <input type="tel"
								id="phone" name="phone" placeholder="Enter your phone number"
								pattern="[0-9]{10}" maxlength="10" autocomplete="tel" required>

							<small> Enter a valid 10-digit mobile number. </small>

						</div>


						<!-- Address -->

						<div class="form-group">

							<label for="address">Delivery Address</label>

							<textarea id="address" name="address" rows="3"
								placeholder="Enter your complete delivery address"
								autocomplete="street-address" required></textarea>

						</div>


						<!-- Select Role -->
						<div class="form-group">
							<label for="role">Select Role</label> <select id="role"
								name="role" required>
								<option value="Customer" selected>Customer</option>
								<option value="Admin">Admin</option>
							</select>
						</div>

						<!-- Password -->

						<div class="form-group">

							<label for="password">Password</label> <input type="password"
								id="password" name="password"
								placeholder="Create a strong password" minlength="8"
								autocomplete="new-password" required>

						</div>


						<!-- Confirm Password -->

						<div class="form-group">

							<label for="confirmPassword"> Confirm Password </label> <input
								type="password" id="confirmPassword" name="confirmPassword"
								placeholder="Re-enter your password" minlength="8"
								autocomplete="new-password" required>

						</div>


						<!-- Terms -->

						<div class="form-checkbox">

							<input type="checkbox" id="terms" required> <label
								for="terms"> I agree to the Terms and Conditions. </label>

						</div>


						<!-- Submit -->

						<button type="submit" class="btn btn-primary auth-submit">

							Create My Account →</button>

					</form>


					<!-- Login Link -->

					<div class="auth-switch">

						Already registered? <a href="<%=contextPath%>/jsp/signin.jsp">
							Sign in here </a>

					</div>

				</div>

			</section>

		</div>

	</main>


	<%@ include file="/jsp/includes/site-footer.jspf"%>


	<!-- ================= PASSWORD VALIDATION ================= -->

	<script>
		function validatePassword() {

			let password = document.getElementById("password").value;

			let confirmPassword = document.getElementById("confirmPassword").value;

			if (password !== confirmPassword) {

				alert("Password and Confirm Password do not match.");

				return false;
			}

			return true;
		}
	</script>

</body>
</html>
