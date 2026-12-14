
<%@page import="com.model.CartItem"%>
<%@page import="java.util.Map"%>
<%@page import="com.model.Cart"%>
<%@ page import="com.model.User"%>
<%@ page import="com.model.Restaurant"%>
<%@ page import="com.dao.imp.RestaurantDAOImp"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
    Cart cart = (Cart) session.getAttribute("cart");
    User checkoutUser = (User) session.getAttribute("user");
    Restaurant checkoutRestaurant = null;
    Integer checkoutRestaurantId = (Integer) session.getAttribute("restaurantid");
    if (checkoutRestaurantId != null) {
        checkoutRestaurant = new RestaurantDAOImp().getRestaurant(checkoutRestaurantId);
    }
    String checkoutError = request.getParameter("error");

    double itemTotal = 0;
    double cgst = 0;
    double sgst = 0;
    double deliveryCharge = 30;
    double discount = 10;
    double grandTotal = 0;

    Map<Integer, CartItem> items = null;

    if (cart != null && cart.getItem() != null) {
        items = cart.getItem();

        for (CartItem cartItem : items.values()) {
            itemTotal += cartItem.getPrice() * cartItem.getQuantity();
        }
    }

    if (items == null || items.isEmpty()) {
        deliveryCharge = 0;
        discount = 0;
    }

    cgst = itemTotal * 0.025;
    sgst = itemTotal * 0.025;

    grandTotal = itemTotal + cgst + sgst
            + deliveryCharge - discount;
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Checkout | TastUp</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/checkout.css">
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


	<!-- PAGE HEADING -->
	<section class="checkout-hero">
		<div class="checkout-container">

			<p class="eyebrow">JUST A FEW DETAILS TO GO</p>

			<h1>
				Where should we <span>deliver?</span>
			</h1>

			<p>Add your delivery details, choose a payment method, and review your order.</p>

			<div class="breadcrumb">
				<a href="<%=request.getContextPath()%>/home">Home</a> <span>/</span>
				<a href="<%=request.getContextPath()%>/jsp/cart.jsp">Cart</a> <span>/</span>
				<strong>Checkout</strong>
			</div>

		</div>
	</section>


	<!-- CHECKOUT MAIN SECTION -->
	<main class="checkout-section">
		<div class="checkout-container">
			<% if ("payment".equals(checkoutError)) { %>
			<div class="checkout-alert" role="alert">
				Please choose a valid payment method and try again.
			</div>
			<% } else if ("order_failed".equals(checkoutError)) { %>
			<div class="checkout-alert" role="alert">
				We could not place your order. Please try again.
			</div>
			<% } %>

			<div class="checkout-layout">

				<!-- ONE FORM FOR BOTH COLUMNS -->
				<form id="checkoutForm"
					action="<%=request.getContextPath()%>/checkout" method="post">

					<!-- LEFT COLUMN -->
					<section class="checkout-left">

						<!-- DELIVERY INFORMATION -->
						<div class="checkout-card">

							<div class="section-heading">
								<div class="step-number">01</div>

								<div>
									<h2>Delivery Information</h2>
									<p>Tell us where your order should go.</p>
								</div>
							</div>

							<div class="customer-form">

								<div class="form-group">
									<label for="username">Full Name *</label> <input type="text"
										id="username" name="username"
										value="<%=checkoutUser != null && checkoutUser.getName() != null ? checkoutUser.getName() : ""%>"
										placeholder="Enter your full name" required>
								</div>

								<div class="form-group">
									<label for="mobile">Mobile Number *</label> <input type="tel"
										id="mobile" name="mobile"
										value="<%=checkoutUser != null && checkoutUser.getPhone() != null ? checkoutUser.getPhone() : ""%>"
										placeholder="Enter 10-digit mobile number" maxlength="10"
										pattern="[0-9]{10}" required>
								</div>

								<div class="form-group">
									<label for="email">Email Address</label> <input type="email"
										id="email" name="email"
										value="<%=checkoutUser != null && checkoutUser.getEmail() != null ? checkoutUser.getEmail() : ""%>"
										placeholder="Enter your email address">
								</div>

								<div class="form-group">
									<label for="address">Full Address *</label>
									<textarea id="address" name="address" rows="3"
										placeholder="House number, street, area..." required><%=checkoutUser != null && checkoutUser.getAddress() != null ? checkoutUser.getAddress() : ""%></textarea>
								</div>

								<div class="form-row">

									<div class="form-group">
										<label for="city">City *</label> <input type="text" id="city"
											name="city" placeholder="Enter city" required>
									</div>

									<div class="form-group">
										<label for="pincode">PIN Code *</label> <input type="text"
											id="pincode" name="pincode" placeholder="6-digit PIN code"
											maxlength="6" pattern="[0-9]{6}" required>
									</div>

								</div>

								<div class="form-group">
									<label for="landmark">Nearest Landmark</label> <input
										type="text" id="landmark" name="landmark"
										placeholder="E.g. Near bus stop, school, temple">
								</div>

								<div class="form-group">
									<label for="instructions">Delivery Instructions</label>
									<textarea id="instructions" name="instructions" rows="2"
										placeholder="Any special delivery instructions?"></textarea>
								</div>

							</div>
						</div>


						<!-- PAYMENT METHOD -->
						<div class="checkout-card">

							<div class="section-heading">
								<div class="step-number">02</div>

								<div>
									<h2>Payment Method</h2>
									<p>Choose how you'd like to pay for this order.</p>
								</div>
							</div>

							<div class="payment-options">

								<label class="payment-option"> <input type="radio"
									name="paymentMethod" value="UPI"> <span
									class="payment-icon">📱</span> <span class="payment-details">
										<strong>UPI Payment</strong> <small> Google Pay,
											PhonePe, Paytm and other UPI apps </small>
								</span> <span class="radio-circle"></span>
								</label> <label class="payment-option"> <input type="radio"
									name="paymentMethod" value="CARD"> <span
									class="payment-icon">💳</span> <span class="payment-details">
										<strong>Credit / Debit Card</strong> <small> Pay
											securely using your bank card </small>
								</span> <span class="radio-circle"></span>
								</label> <label class="payment-option"> <input type="radio"
									name="paymentMethod" value="NET_BANKING"> <span
									class="payment-icon">🏦</span> <span class="payment-details">
										<strong>Net Banking</strong> <small> Pay through your
											bank account </small>
								</span> <span class="radio-circle"></span>
								</label> <label class="payment-option"> <input type="radio"
									name="paymentMethod" value="COD" checked> <span
									class="payment-icon">💵</span> <span class="payment-details">
										<strong>Cash on Delivery</strong> <small> Pay when
											your order arrives </small>
								</span> <span class="radio-circle"></span>
								</label>

							</div>
						</div>


						<!-- SECURITY INFORMATION -->
						<div class="secure-information">

							<span>🔒</span>

							<div>
								<strong>Your information is safe with us.</strong>
								<p>Your delivery and payment details are used to process
									your order.</p>
							</div>

						</div>

					</section>


					<!-- RIGHT COLUMN -->
					<aside class="checkout-right">

						<div class="order-summary">

							<!-- SUMMARY HEADING -->
							<div class="summary-heading">

								<div>
									<p class="summary-kicker">YOUR ORDER</p>
									<h2>Order Summary</h2>
								</div>

								<span class="order-icon">🛒</span>

							</div>


							<!-- RESTAURANT INFORMATION -->
							<div class="restaurant-details">

								<span>🍽️</span>

								<div>
									<strong><%=checkoutRestaurant != null ? checkoutRestaurant.getName() : "Your restaurant"%></strong>
									<small><%=checkoutRestaurant != null ? checkoutRestaurant.getCuisineType() : "Selected for this order"%></small>
								</div>

							</div>


							<!-- ORDERED FOOD ITEMS -->
							<div class="ordered-items">

								<%
                                    if (items != null && !items.isEmpty()) {

                                        for (CartItem cartItem : items.values()) {

                                            double foodTotal =
                                                cartItem.getPrice() * cartItem.getQuantity();
                                %>

								<div class="ordered-item">

									<div>
										<strong><%=cartItem.getItemName()%></strong> <small>
											Quantity: <%=cartItem.getQuantity()%>
										</small>
									</div>

									<strong> ₹<%=String.format("%.2f", foodTotal)%>
									</strong>

								</div>

								<%
                                        }

                                    } else {
                                %>

								<p>Your cart is empty. Add a dish before continuing to checkout.</p>

								<%
                                    }
                                %>

							</div>


							<!-- PRICE BREAKDOWN -->
							<div class="price-breakdown">

								<h3>Bill Details</h3>

								<div class="bill-row">
									<span>Item Total</span> <strong> ₹<%=String.format("%.2f", itemTotal)%>
									</strong>
								</div>

								<div class="bill-row">
									<span>CGST (2.5%)</span> <strong> ₹<%=String.format("%.2f", cgst)%>
									</strong>
								</div>

								<div class="bill-row">
									<span>SGST (2.5%)</span> <strong> ₹<%=String.format("%.2f", sgst)%>
									</strong>
								</div>

								<div class="bill-row">
									<span>Delivery Charge</span> <strong> ₹<%=String.format("%.2f", deliveryCharge)%>
									</strong>
								</div>

								<div class="bill-row discount-row">
									<span>Discount</span> <strong> - ₹<%=String.format("%.2f", discount)%>
									</strong>
								</div>

							</div>


							<!-- GRAND TOTAL -->
							<div class="grand-total">

								<div>
									<span>Grand Total</span> <small>Inclusive of applicable
										charges</small>
								</div>

								<strong> ₹<%=String.format("%.2f", grandTotal)%>
								</strong>

							</div>


							<!-- SUBMIT BUTTON -->
							<button type="submit" class="proceed-payment-btn"
								<%= (items == null || items.isEmpty()) ? "disabled" : "" %>>

								Proceed to Payment <span>→</span>

							</button>

							<p class="payment-note">🔒 Secure checkout experience</p>

						</div>


						<!-- DELIVERY ESTIMATE -->
						<div class="delivery-estimate">

							<span>🛵</span>

							<div>
								<strong>Fast Delivery</strong>
								<p>Estimated delivery time: 30–40 minutes</p>
							</div>

						</div>

					</aside>

				</form>

			</div>
		</div>
	</main>


	<%@ include file="/jsp/includes/site-footer.jspf" %>

</body>
</html>