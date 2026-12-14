<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%@ page import="java.util.Date"%>

<%
    Integer orderId = (Integer) request.getAttribute("orderId");
    Double totalAmount = (Double) request.getAttribute("totalAmount");
    String paymentMethod = (String) request.getAttribute("paymentMethod");
    String orderStatus = (String) request.getAttribute("orderStatus");
    Date orderDate = (Date) request.getAttribute("orderDate");

    if (orderId == null) orderId = 0;
    if (totalAmount == null) totalAmount = 0.0;
    if (paymentMethod == null) paymentMethod = "COD";
    if (orderStatus == null) orderStatus = "Pending";
    if (orderDate == null) orderDate = new Date();

    String formattedDate = new SimpleDateFormat("dd MMM yyyy").format(orderDate);

    String displayPayment = paymentMethod;
    if ("COD".equalsIgnoreCase(paymentMethod)) {
        displayPayment = "Cash on Delivery";
    } else if ("UPI".equalsIgnoreCase(paymentMethod)) {
        displayPayment = "UPI Payment";
    } else if ("CARD".equalsIgnoreCase(paymentMethod)) {
        displayPayment = "Credit / Debit Card";
    } else if ("NET_BANKING".equalsIgnoreCase(paymentMethod)) {
        displayPayment = "Net Banking";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Order Confirmed | TastUp</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/order-confirmation.css">
<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/site-shell.css">

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap"
	rel="stylesheet">
</head>

<body>

	<%@ include file="/jsp/includes/site-header.jspf" %>

	<!-- MAIN CONFIRMATION -->
	<main class="confirmation-section">
		<div class="confirmation-container">

			<!-- SUCCESS CARD -->
			<section class="success-card">

				<div class="success-icon">
					<svg viewBox="0 0 24 24">
                        <path d="M5 12.5L10 17L20 7"></path>
                    </svg>
				</div>

				<p class="success-label">ORDER PLACED</p>

				<h1>
					Your order is <span>placed.</span>
				</h1>

				<p class="success-message">The restaurant has received your order.
					You can find its status and details below.</p>

				<div class="order-badge">
					<span>✓</span> Order placed successfully
				</div>

			</section>

			<!-- ORDER INFORMATION -->
			<section class="order-details-card">

				<div class="card-heading">
					<div>
						<p class="eyebrow">ORDER INFORMATION</p>
						<h2>Order Details</h2>
					</div>
					<span class="order-icon">🧾</span>
				</div>

				<div class="order-info-grid">

					<div class="info-box">
						<span>Order ID</span> <strong>#<%=orderId%></strong>
					</div>

					<div class="info-box">
						<span>Order Date</span> <strong><%=formattedDate%></strong>
					</div>

					<div class="info-box">
						<span>Payment Method</span> <strong><%=displayPayment%></strong>
					</div>

					<div class="info-box">
						<span>Order Status</span> <strong class="status"><%=orderStatus%></strong>
					</div>

				</div>

				<div class="total-row">
					<span>Total Amount</span> <strong>₹<%=String.format("%.2f", totalAmount)%></strong>
				</div>

			</section>

			<!-- ORDER TRACKING -->
			<section class="tracking-card">

				<p class="eyebrow">WHAT HAPPENS NEXT?</p>
				<h2>Your Food Journey</h2>

				<p class="tracking-description">Check back here for updates as your order moves along.</p>

				<div class="tracking-steps">

					<div class="tracking-step completed">
						<div class="tracking-icon">✓</div>
						<div class="tracking-text">
							<strong>Order Placed</strong> <small>Your order has been
								received.</small>
						</div>
					</div>

					<div class="tracking-line"></div>

					<div class="tracking-step">
						<div class="tracking-icon">👨‍🍳</div>
						<div class="tracking-text">
							<strong>Preparing Food</strong> <small>Restaurant is
								preparing your meal.</small>
						</div>
					</div>

					<div class="tracking-line"></div>

					<div class="tracking-step">
						<div class="tracking-icon">🛵</div>
						<div class="tracking-text">
							<strong>Out for Delivery</strong> <small>Your food is on
								its way.</small>
						</div>
					</div>

					<div class="tracking-line"></div>

					<div class="tracking-step">
						<div class="tracking-icon">🏠</div>
						<div class="tracking-text">
							<strong>Delivered</strong> <small>Enjoy your delicious
								meal!</small>
						</div>
					</div>

				</div>
			</section>

			<!-- THANK YOU MESSAGE -->
			<section style="
    display: block !important;
    background-color: #ff7a00 !important;
    color: white !important;
    padding: 30px;
    margin: 25px 0;
    border-radius: 18px;
    text-align: center;
    position: relative;
    z-index: 9999;
">
    <div style="font-size: 30px; color: white;">
        🍕 🍔 🍟
    </div>

    <h2 style="color: white !important;">
        Thanks for choosing TastUp.
    </h2>

    <p style="color: white !important;">
        We hope you enjoy your meal.
    </p>
</section>

			<!-- ACTION BUTTONS -->
			<div class="confirmation-actions">

				<a href="<%=request.getContextPath()%>/restaurants"
					class="primary-btn"> Explore More Restaurants <span>→</span>
				</a> <a href="<%=request.getContextPath()%>/my-orders"
					class="secondary-btn"> View My Orders </a>

			</div>

			<p class="support-text">
				Need help with your order? <a href="mailto:support@tastup.com">Contact us</a>
			</p>

		</div>
	</main>

	<%@ include file="/jsp/includes/site-footer.jspf" %>

</body>
</html>
