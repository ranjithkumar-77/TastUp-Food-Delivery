<%@ page import="com.model.CartItem"%>
<%@ page import="com.model.Cart"%>
<%@ page import="com.model.Menu"%>
<%@ page import="com.dao.imp.MenuDAOImp"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Your Cart | TastUp</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/style.css">

<link rel="stylesheet" href="<%=request.getContextPath()%>/css/cart.css">
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/site-shell.css">
</head>

<body>

	<%@ include file="/jsp/includes/site-header.jspf" %>

	<%
	Cart cart = (Cart) session.getAttribute("cart");
	int totalQuantity = 0;
	int totalprice = 0;

	if (cart != null && !cart.getItem().isEmpty()) {
		for (CartItem cartItem : cart.getItem().values()) {
			totalQuantity += cartItem.getQuantity();
			totalprice += cartItem.getItemTotal();
		}
	}
	%>

	<main>

		<!-- CART PAGE BANNER -->
		<section class="cart-hero">
			<div class="container cart-hero-content">

				<div class="cart-breadcrumb">
					<a href="<%=request.getContextPath()%>/home">Home</a> <span>›</span>
					<span>My Cart</span>
				</div>

				<div class="cart-hero-text">
					<span class="cart-eyebrow">ONE STEP CLOSER TO A GREAT MEAL</span>
					<h1>Your cart</h1>
					<p>Review your items and quantities. When everything looks right,
						continue to checkout.</p>
				</div>

			</div>
		</section>

		<!-- CART CONTENT -->
		<section class="cart-page-section">
			<div class="container">

				<div class="cart-page-heading">
					<div>
						<span class="cart-section-kicker">YOUR SELECTION</span>
						<h2>Items in your cart</h2>
					</div>

					<span class="cart-item-count"><%=totalQuantity%> item<%=totalQuantity == 1 ? "" : "s"%></span>
				</div>

				<div class="cart-layout">

					<!-- LEFT: CART ITEMS -->
					<div class="cart-items-section">

						<%
						if (cart != null && !cart.getItem().isEmpty()) {
							MenuDAOImp menuDAO = new MenuDAOImp();
							for (CartItem cartItem : cart.getItem().values()) {
								String cartImagePath = cartItem.getImagePath();
								if (cartImagePath == null || cartImagePath.trim().isEmpty()) {
									Menu menuForImage = menuDAO.getMenu(cartItem.getMenuID());
									if (menuForImage != null) {
										cartImagePath = menuForImage.getImagePath();
									}
								}
								if (cartImagePath == null || cartImagePath.trim().isEmpty()) {
									cartImagePath = "images/menu/veg-fried-rice.jpg";
								}
								if (cartImagePath.startsWith("http://") || cartImagePath.startsWith("https://")) {
									// keep remote URLs as-is
								} else if (!cartImagePath.startsWith(request.getContextPath() + "/")
										&& !cartImagePath.startsWith("/")) {
									cartImagePath = request.getContextPath() + "/" + cartImagePath;
								} else if (cartImagePath.startsWith("/") && !cartImagePath.startsWith(request.getContextPath())) {
									cartImagePath = request.getContextPath() + cartImagePath;
								}
						%>

						<article class="cart-item">

							<div class="cart-item-image">
								<img src="<%=cartImagePath%>"
									alt="<%=cartItem.getItemName()%>"
									onerror="this.onerror=null;this.src='<%=request.getContextPath()%>/images/menu/veg-fried-rice.jpg';">
							</div>

							<div class="cart-item-details">

								<span class="cart-food-category">YOUR ORDER</span>

								<h3><%=cartItem.getItemName()%></h3>

								<p>Adjust the quantity here, or remove this item from your order.</p>

								<div class="cart-item-bottom">

									<span class="cart-item-price"> ₹<%=cartItem.getItemTotal()%>
									</span>

									<div class="quantity-control">

										<!-- DECREASE QUANTITY -->
										<form action="<%=request.getContextPath()%>/callCartServlet"
											method="post">

											<input type="hidden" name="menuId"
												value="<%=cartItem.getMenuID()%>"> <input
												type="hidden" name="quantity" value="-1"> <input
												type="hidden" name="action" value="update"> <input
												type="hidden" name="restaurantid"
												value="<%=cartItem.getRestaurantID()%>">

											<button type="submit" data-action="decrease"
												aria-label="Decrease quantity">-</button>
										</form>

										<span><%=cartItem.getQuantity()%></span>

										<!-- INCREASE QUANTITY -->
										<form action="<%=request.getContextPath()%>/callCartServlet"
											method="post">

											<input type="hidden" name="menuId"
												value="<%=cartItem.getMenuID()%>"> <input
												type="hidden" name="quantity" value="1"> <input
												type="hidden" name="action" value="update"> <input
												type="hidden" name="restaurantid"
												value="<%=cartItem.getRestaurantID()%>">

											<button type="submit" data-action="increase"
												aria-label="Increase quantity">+</button>
										</form>

									</div>
								</div>
							</div>

							<!-- REMOVE CART ITEM -->
							<form action="<%=request.getContextPath()%>/callCartServlet"
								method="post">

								<input type="hidden" name="action" value="delete"> <input
									type="hidden" name="menuId" value="<%=cartItem.getMenuID()%>">

								<input type="hidden" name="restaurantid"
									value="<%=cartItem.getRestaurantID()%>">

								<button class="remove-cart-item" type="submit"
									aria-label="Remove <%=cartItem.getItemName()%>">×</button>
							</form>

						</article>

						<%
						}
						} else {
						%>

						<div class="empty-cart">
							<div class="empty-cart-icon">🛒</div>

							<h2>Your next favorite meal starts here.</h2>

							<p>Browse the restaurants and add a dish to get your order started.</p>

							<a href="<%=request.getContextPath()%>/restaurants"
								class="button button-primary"> Browse Restaurants </a>
						</div>

						<%
						}
						%>

						<!-- CONTINUE SHOPPING -->
						<a
							href="<%=request.getContextPath()%><%=session.getAttribute("restaurantid") == null ? "/restaurants" : "/restaurant-menu?restaurantid=" + session.getAttribute("restaurantid")%>"
							class="continue-shopping"> <span>←</span> Explore menus
						</a>

					</div>

					<!-- RIGHT: ORDER SUMMARY -->
					<aside class="cart-summary">

						<div class="summary-heading">
							<h2>Order Summary</h2>
							<span><%=totalQuantity%> item<%=totalQuantity == 1 ? "" : "s"%></span>
						</div>

						<!-- DELIVERY INFORMATION -->
						<div class="delivery-info">

							<div class="delivery-icon">🛵</div>

							<div>
								<h3>Delivery details</h3>
								<p>Confirm your address during checkout.</p>
							</div>

						</div>

						<!-- CUSTOMER DETAILS -->
						<div class="price-details">

							<div class="summary-row">
								<span>Items</span> <span><%=totalQuantity%></span>
							</div>

							<div class="summary-row">
								<span>Subtotal</span> <span>₹<%=totalprice%></span>
							</div>

						</div>

						<!-- CART TOTAL -->
						<div class="summary-total">
							<span>Subtotal</span> <strong>₹<%=totalprice%></strong>
						</div>
						<% if (totalQuantity > 0) { %>
						<a href="<%=request.getContextPath()%>/jsp/checkout.jsp"
							class="checkout-btn"> Continue to checkout <span>→</span>
						</a>
						<% } else { %>
						<a href="<%=request.getContextPath()%>/restaurants"
							class="checkout-btn"> Browse restaurants <span>→</span>
						</a>
						<% } %>
					</aside>

				</div>

				<!-- BENEFITS -->
				<section class="cart-benefits">
					<div class="container cart-benefits-grid">

						<div class="cart-benefit">
							<span>🚀</span>
							<div>
								<h3>Made for convenience</h3>
								<p>Manage every item before you place your order.</p>
							</div>
						</div>

						<div class="cart-benefit">
							<span>🥗</span>
							<div>
								<h3>Your order, your way</h3>
								<p>Update quantities or remove items at any time.</p>
							</div>
						</div>

						<div class="cart-benefit">
							<span>🔒</span>
							<div>
								<h3>Clear order total</h3>
								<p>Review your subtotal before checkout.</p>
							</div>
						</div>

					</div>
				</section>

			</div>
		</section>

	</main>

	<%@ include file="/jsp/includes/site-footer.jspf" %>

	<!-- AJAX CART HANDLER -->
	<script>
    (function () {
        let cartRequestInProgress = false;

        function isCartForm(form) {
            if (!(form instanceof HTMLFormElement)) {
                return false;
            }

            const action = form.getAttribute("action");
            return action !== null
                && new URL(action, window.location.href).pathname.endsWith("/callCartServlet");
        }

        function updateItemCount(section) {
            const totalQuantityElement = section.querySelector(
                ".price-details .summary-row:first-child span:last-child"
            );
            const itemCountElement = section.querySelector(".cart-item-count");

            if (!totalQuantityElement || !itemCountElement) {
                return;
            }

            const totalQuantity = Number(totalQuantityElement.textContent.trim());
            if (Number.isFinite(totalQuantity)) {
                itemCountElement.textContent = totalQuantity
                    + (totalQuantity === 1 ? " item" : " items");
            }
        }

        async function updateCart(form) {
            if (cartRequestInProgress) {
                return;
            }

            cartRequestInProgress = true;
            document.querySelectorAll(".cart-page-section button[type='submit']")
                .forEach(button => button.disabled = true);

            try {
                const response = await fetch(form.getAttribute("action"), {
                    method: form.getAttribute("method") || "POST",
                    body: new URLSearchParams(new FormData(form)),
                    credentials: "same-origin"
                });

                if (!response.ok) {
                    throw new Error("Server error: " + response.status);
                }

                const html = await response.text();
                const updatedDocument = new DOMParser().parseFromString(html, "text/html");
                const currentSection = document.querySelector(".cart-page-section");
                const updatedSection = updatedDocument.querySelector(".cart-page-section");

                if (!currentSection || !updatedSection) {
                    throw new Error("Updated cart section not found in response");
                }

                updateItemCount(updatedSection);
                currentSection.replaceWith(updatedSection);
            } catch (error) {
                console.error("Cart update failed:", error);
                window.alert("Could not update your cart. Please try again.");
            } finally {
                cartRequestInProgress = false;
                document.querySelectorAll(".cart-page-section button[type='submit']")
                    .forEach(button => button.disabled = false);
            }
        }

        updateItemCount(document.querySelector(".cart-page-section"));

        document.addEventListener("click", function (event) {
            if (!(event.target instanceof Element)) {
                return;
            }

            const button = event.target.closest("button[type='submit']");
            if (!button || !isCartForm(button.form)) {
                return;
            }

            event.preventDefault();
            updateCart(button.form);
        });

        document.addEventListener("submit", function (event) {
            if (!isCartForm(event.target)) {
                return;
            }

            event.preventDefault();
            updateCart(event.target);
        });
    })();
    </script>

</body>
</html>