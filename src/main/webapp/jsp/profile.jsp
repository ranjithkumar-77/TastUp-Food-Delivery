
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.model.User"%>

<%
User user = (User) session.getAttribute("user");

if (user == null) {
	response.sendRedirect(request.getContextPath() + "/jsp/signup.jsp");
	return;
}

String name = user.getName() == null ? "" : user.getName();
String email = user.getEmail() == null ? "" : user.getEmail();
String phone = user.getPhone() == null ? "" : user.getPhone();
String address = user.getAddress() == null ? "" : user.getAddress();
String role = user.getRole() == null ? "Customer" : user.getRole();

String initial = name.isEmpty() ? "U" : name.substring(0, 1).toUpperCase();
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Profile | TastUp</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link
	href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap"
	rel="stylesheet">

<!-- Common CSS: Navbar, Footer and shared styles -->


<!-- Profile page CSS -->
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/style.css">

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/profile.css?v=2">
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/site-shell.css">
</head>

<body>

	<%@ include file="/jsp/includes/site-header.jspf" %>


	<main class="page-container">

		<div class="breadcrumb">
			<a href="<%=request.getContextPath()%>/home">Home</a> <span>/</span>
			<span>My Profile</span>
		</div>


		<section class="page-heading">
			<div>
				<span class="eyebrow">YOUR ACCOUNT</span>
				<h1>My Profile</h1>
				<p>Update your contact details, delivery address, and account security settings.</p>
			</div>
		</section>


		<div class="profile-layout">

			<!-- Profile Sidebar -->

			<aside class="profile-sidebar">

				<div class="profile-user-card">

					<div class="profile-avatar">
						<%=initial%>
					</div>

					<h2><%=name%></h2>

					<p><%=email%></p>

					<span class="member-badge">TastUp account</span>

				</div>


				<nav class="profile-menu">

					<a href="#personal-info" class="active"> <span>👤</span>
						Personal Information
					</a> <a href="#address"> <span>📍</span> Delivery Address
					</a><a href="<%=request.getContextPath()%>/my-orders"> My Orders
					</a> <a href="#account-settings"> <span>⚙️</span> Account Settings
					</a> <a href="<%=request.getContextPath()%>/logout" class="logout-link">
						<span>↪</span> Logout
					</a>

				</nav>

			</aside>


			<!-- Profile Main Content -->

			<div class="profile-content">


				<!-- Personal Information -->

				<section class="content-card" id="personal-info">

					<div class="section-title">
						<div>
							<h2>Personal Information</h2>
							<p>Keep your name, email, and phone number up to date.</p>
						</div>
					</div>

					<%
					String status = request.getParameter("status");

					if ("success".equals(status)) {
					%>
					<p class="success-message">Profile updated successfully!</p>
					<%
					} else if ("invalid".equals(status)) {
					%>
					<p class="error-message">Please fill in all required fields.</p>
					<%
					}
					%>
					<form action="<%=request.getContextPath()%>/update-profile"
						method="post">

						<div class="form-grid">

							<div class="form-group">

								<label for="name">Full Name</label> <input type="text" id="name"
									name="name" value="<%=name%>"
									placeholder="Enter your full name" required>

							</div>


							<div class="form-group">

								<label for="email">Email Address</label> <input type="email"
									id="email" name="email" value="<%=email%>"
									placeholder="Enter your email" required>

							</div>


							<div class="form-group">

								<label for="phone">Phone Number</label> <input type="tel"
									id="phone" name="phone" value="<%=phone%>"
									placeholder="Enter your phone number" required>

							</div>


							<div class="form-group">

								<label for="role">Account Role</label> <input type="text"
									id="role" value="<%=role%>" disabled>

							</div>

						</div>


						<div class="form-actions">

							<button type="reset" class="btn btn-outline">Reset</button>

							<button type="submit" class="btn btn-primary">Save
								Changes</button>

						</div>

					</form>

				</section>



				<!-- Delivery Address -->

				<section class="content-card" id="address">

					<div class="section-title">
						<div>
							<h2>Delivery Address</h2>
							<p>Review the address used when arranging delivery.</p>
						</div>
					</div>
					<%
					String addressStatus = request.getParameter("address");

					if ("success".equals(addressStatus)) {
					%>
					<p class="success-message">Delivery address updated
						successfully!</p>
					<%
					}
					%>

					<div class="saved-address-card">

						<div class="address-info">

							<div class="address-icon">🏠</div>

							<div>

								<span class="address-type">HOME</span>

								<h3><%=name%></h3>

								<p>
									<%=address.isEmpty() ? "No address saved yet. Add one before your next checkout." : address%>
								</p>

								<p>
									Phone:
									<%=phone%></p>

							</div>

						</div>

						<a href="<%=request.getContextPath()%>/jsp/edit-address.jsp"
							class="btn-edit"> Edit Address </a>
					</div>

				</section>



				<!-- Account Settings -->

				<section class="content-card" id="account-settings">

					<div class="section-title">
						<div>
							<h2>Account Settings</h2>
							<p>Change your password to help protect your account.</p>
						</div>
					</div>


					<div class="settings-row">

						<div>
							<h3>Change Password</h3>
							<p>Update your password to keep your account secure.</p>
						</div>

						<a href="<%=request.getContextPath()%>/jsp/change-password.jsp"
							class="btn btn-outline"> Change Password </a>

					</div>


					<div class="settings-row">
						<div>
							<a href="<%=request.getContextPath()%>/logout">Logout</a>
							<p>Sign out from your TastUp account.</p>
						</div>

						<a href="<%=request.getContextPath()%>/logout"
							class="btn btn-danger"> Logout </a>

					</div>

				</section>


			</div>

		</div>

	</main>



	<%@ include file="/jsp/includes/site-footer.jspf" %>

</body>
</html>