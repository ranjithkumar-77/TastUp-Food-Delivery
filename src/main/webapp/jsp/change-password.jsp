<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.model.User"%>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/signup.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Change Password | TastUp</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/style.css">

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/profile.css">
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/site-shell.css">
</head>

<body>

	<%@ include file="/jsp/includes/site-header.jspf" %>

	<main class="page-container">

		<div class="breadcrumb">
			<a href="<%=request.getContextPath()%>/home">Home</a> <span>/</span>
			<a href="<%=request.getContextPath()%>/jsp/profile.jsp">My
				Profile</a> <span>/</span> <span>Change Password</span>
		</div>

		<section class="page-heading">
			<div>
				<span class="eyebrow">ACCOUNT SECURITY</span>
				<h1>Change Password</h1>
				<p>Choose a new password to keep your TastUp account up to date.</p>
			</div>
		</section>

		<section class="content-card" style="max-width: 650px;">

			<div class="section-title">
				<div>
					<h2>Set a new password</h2>
					<p>Enter your current password, then confirm your new one.</p>
				</div>
			</div>

			<form action="<%=request.getContextPath()%>/change-password"
				method="post">

				<div class="form-group">
					<label for="currentPassword">Current Password</label> <input
						type="password" id="currentPassword" name="currentPassword"
						placeholder="Enter current password" required>
				</div>

				<div class="form-group">
					<label for="newPassword">New Password</label> <input
						type="password" id="newPassword" name="newPassword"
						placeholder="Enter new password" required>
				</div>

				<div class="form-group">
					<label for="confirmPassword">Confirm New Password</label> <input
						type="password" id="confirmPassword" name="confirmPassword"
						placeholder="Confirm new password" required>
				</div>

				<div class="form-actions">
					<a href="<%=request.getContextPath()%>/jsp/profile.jsp"
						class="btn btn-outline">Cancel</a>

					<button type="submit" class="btn btn-primary">Save new password</button>
				</div>

				<%
String status = request.getParameter("status");

if ("wrong".equals(status)) {
%>
				<p class="error-message">Current password is incorrect.</p>
				<%
} else if ("mismatch".equals(status)) {
%>
				<p class="error-message">New password and confirm password do
					not match.</p>
				<%
} else if ("weak".equals(status)) {
%>
				<p class="error-message">New password must contain at least 8
					characters.</p>
				<%
} else if ("same".equals(status)) {
%>
				<p class="error-message">New password must be different from
					your current password.</p>
				<%
} else if ("invalid".equals(status)) {
%>
				<p class="error-message">Please fill in all fields.</p>
				<%
} else if ("error".equals(status)) {
%>
				<p class="error-message">Unable to update password. Please try
					again.</p>
				<%
}
%>

			</form>

		</section>

	</main>

	<%@ include file="/jsp/includes/site-footer.jspf" %>

</body>
</html>