
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
if (session.getAttribute("resetOTP") == null || session.getAttribute("resetUserId") == null) {
	response.sendRedirect(request.getContextPath() + "/jsp/forgot-password.jsp");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Verify OTP | TastUp</title>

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
			<section class="recovery-card" aria-labelledby="verify-otp-title">
				<div class="recovery-progress" aria-label="Password reset progress">
					<span class="recovery-step complete">1</span>
					<span class="recovery-line complete"></span>
					<span class="recovery-step active">2</span>
					<span class="recovery-line"></span>
					<span class="recovery-step">3</span>
				</div>

				<div class="recovery-heading">
					<span class="recovery-kicker">ACCOUNT RECOVERY</span>
					<h1 id="verify-otp-title">Verify your OTP</h1>
					<p>Enter the 6-digit verification code sent to your registered email address.</p>
				</div>

				<%
				String error = request.getParameter("error");
				if ("invalid".equals(error)) {
				%>
				<div class="recovery-message error" role="alert">
					The OTP is incorrect. Please check the code and try again.
				</div>
				<%
				} else if ("expired".equals(error)) {
				%>
				<div class="recovery-message error" role="alert">
					This OTP has expired. Request a new code and try again.
				</div>
				<%
				}
				%>

				<form action="<%=request.getContextPath()%>/verify-otp" method="post"
					class="recovery-form" autocomplete="one-time-code">
					<label for="otp">Verification code</label>
					<input type="text" id="otp" name="otp"
						class="recovery-otp-input"
						placeholder="000000" pattern="[0-9]{6}"
						maxlength="6" inputmode="numeric" aria-describedby="otp-help" required>
					<p id="otp-help" class="recovery-help">The code expires 5 minutes after it is sent.</p>

					<button type="submit" class="recovery-primary-btn">
						Verify &amp; Continue <span aria-hidden="true">→</span>
					</button>
				</form>

				<div class="recovery-footer-link">
					<a href="<%=request.getContextPath()%>/jsp/forgot-password.jsp">
						← Request a new OTP
					</a>
					<a href="<%=request.getContextPath()%>/jsp/signin.jsp">
						Back to sign in
					</a>
				</div>
			</section>
		</div>
	</main>

	<%@ include file="/jsp/includes/site-footer.jspf"%>

</body>
</html>
