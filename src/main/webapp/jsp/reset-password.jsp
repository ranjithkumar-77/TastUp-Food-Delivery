
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
if (!Boolean.TRUE.equals(session.getAttribute("otpVerified")) || session.getAttribute("resetUserId") == null) {

	response.sendRedirect(request.getContextPath() + "/jsp/signin.jsp");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Reset Password | TastUp</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/style.css">
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/site-shell.css">
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/account-recovery.css">
</head>

<body class="signin-page">

	<%@ include file="/jsp/includes/site-header.jspf"%>

	<main class="recovery-main">
		<div class="recovery-shell">
			<section class="recovery-card" aria-labelledby="reset-password-title">
				<div class="recovery-progress" aria-label="Password reset progress">
					<span class="recovery-step complete">1</span>
					<span class="recovery-line complete"></span>
					<span class="recovery-step complete">2</span>
					<span class="recovery-line complete"></span>
					<span class="recovery-step active">3</span>
				</div>

				<div class="recovery-heading">
					<span class="recovery-kicker">CREATE NEW PASSWORD</span>
					<h1 id="reset-password-title">Reset your password</h1>
					<p>Choose a strong password that you have not used for this account before.</p>
				</div>

				<%
				String error = request.getParameter("error");
				if ("mismatch".equals(error)) {
				%>
				<div class="recovery-message error" role="alert">
					The two passwords do not match. Please try again.
				</div>
				<%
				} else if ("invalid".equals(error)) {
				%>
				<div class="recovery-message error" role="alert">
					Your password must contain at least 8 characters.
				</div>
				<%
				} else if ("failed".equals(error)) {
				%>
				<div class="recovery-message error" role="alert">
					The password could not be updated. Please try again.
				</div>
				<%
				}
				%>

				<form action="<%=request.getContextPath()%>/reset-password"
					method="post" class="recovery-form">
					<div class="recovery-field">
						<label for="password">New password</label>
						<input type="password" id="password" name="password"
							placeholder="Enter at least 8 characters"
							minlength="8" autocomplete="new-password" required>
					</div>

					<div class="recovery-field">
						<label for="confirmPassword">Confirm password</label>
						<input type="password" id="confirmPassword" name="confirmPassword"
							placeholder="Re-enter your new password"
							minlength="8" autocomplete="new-password" required>
					</div>

					<p class="recovery-help">Use 8 or more characters for a stronger password.</p>

					<button type="submit" class="recovery-primary-btn">
						Update Password <span aria-hidden="true">→</span>
					</button>
				</form>

				<div class="recovery-footer-link">
					<a href="<%=request.getContextPath()%>/jsp/signin.jsp">
						← Back to sign in
					</a>
				</div>
			</section>
		</div>
	</main>

	<%@ include file="/jsp/includes/site-footer.jspf"%>

</body>
</html>
