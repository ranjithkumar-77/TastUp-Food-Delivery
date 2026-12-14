
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="java.util.Map"%>
<%@ page import="com.model.OrderTable"%>
<%@ page import="com.model.OrderItem"%>
<%@ page import="com.model.Menu"%>

<%
List<OrderTable> orders = (List<OrderTable>) request.getAttribute("orders");

Map<Integer, String> restaurantNames = (Map<Integer, String>) request.getAttribute("restaurantNames");

Map<Integer, List<OrderItem>> orderItemsMap = (Map<Integer, List<OrderItem>>) request.getAttribute("orderItemsMap");

Map<Integer, Menu> menuDetailsMap = (Map<Integer, Menu>) request.getAttribute("menuDetailsMap");
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Orders | TastUp</title>



<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/my-orders.css">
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


	<main>

		<!-- Page Hero -->
		<section class="page-hero orders-hero">

			<div class="container">

				<span class="eyebrow">YOUR ORDER HISTORY</span>

				<h1>
					Your <span>orders</span>
				</h1>

				<p>Check order statuses and revisit the details of orders you've placed.</p>

			</div>

		</section>


		<!-- Orders Section -->
		<section class="section">

			<div class="container">

				<!-- Order Heading -->
				<div class="orders-heading">

					<div>
						<h2>All orders</h2>
						<p>Your recent and past orders, together in one place.</p>
					</div>

					<a href="<%=request.getContextPath()%>/restaurants"
						class="btn btn-primary order-browse-btn"
						style="color:#ffffff !important; -webkit-text-fill-color:#ffffff !important; text-decoration:none !important;">
						Browse Restaurants
					</a>

				</div>


				<!-- Order Filters -->
				<div class="filter-chips order-filters">

					<a href="<%=request.getContextPath()%>/my-orders"
						class="filter-chip active"> All Orders </a> <a
						href="<%=request.getContextPath()%>/my-orders?status=Pending"
						class="filter-chip"> Pending </a> <a
						href="<%=request.getContextPath()%>/my-orders?status=Confirmed"
						class="filter-chip"> Confirmed </a> <a
						href="<%=request.getContextPath()%>/my-orders?status=Preparing"
						class="filter-chip"> Preparing </a> <a
						href="<%=request.getContextPath()%>/my-orders?status=Delivered"
						class="filter-chip"> Delivered </a> <a
						href="<%=request.getContextPath()%>/my-orders?status=Cancelled"
						class="filter-chip"> Cancelled </a>

				</div>


				<!-- Dynamic Order Cards -->

				<%
				if (orders != null && !orders.isEmpty()) {

					for (OrderTable order : orders) {

						String statusClass = "";

						if ("Pending".equalsIgnoreCase(order.getStatus())) {
					statusClass = "status-pending";

						} else if ("Confirmed".equalsIgnoreCase(order.getStatus())) {
					statusClass = "status-confirmed";

						} else if ("Preparing".equalsIgnoreCase(order.getStatus())) {
					statusClass = "status-preparing";

						} else if ("Delivered".equalsIgnoreCase(order.getStatus())) {
					statusClass = "status-delivered";

						} else if ("Cancelled".equalsIgnoreCase(order.getStatus())) {
					statusClass = "status-cancelled";
						}

						String restaurantName = "Restaurant Not Found";

						if (restaurantNames != null && restaurantNames.get(order.getOrderid()) != null) {

					restaurantName = restaurantNames.get(order.getOrderid());
						}

						List<OrderItem> orderItems = null;

						if (orderItemsMap != null) {
					orderItems = orderItemsMap.get(order.getOrderid());
						}
				%>


				<article class="order-card">

					<!-- Order Header -->
					<div class="order-card-header">

						<div class="order-restaurant-info">

							<div class="order-restaurant-icon">🍽️</div>

							<div>

								<h3>
									<%=restaurantName%>
								</h3>

								<p>
									Order #<%=order.getOrderid()%>
									·
									<%=order.getOrderdate()%>
								</p>

							</div>

						</div>

						<span class="order-status <%=statusClass%>"> <%=order.getStatus()%>
						</span>

					</div>


					<div class="order-card-body">

    <div class="order-items-description">

        <strong>Ordered Items</strong>

        <%
        if (orderItems != null && !orderItems.isEmpty()) {
            for (OrderItem item : orderItems) {

                Menu menu = null;

                if (menuDetailsMap != null) {
                    menu = menuDetailsMap.get(item.getMenuid());
                }
        %>

        <div class="order-item-row">

            <% if (menu != null) { %>

                <img
                    src="<%= request.getContextPath() %>/<%= menu.getImagePath() %>"
                    alt="<%= menu.getItemName() %>"
                    class="order-item-image">

                <span class="order-item-name"><%= menu.getItemName() %></span>

            <% } else { %>

                <span class="order-item-name">Food Item Not Found</span>

            <% } %>

            <span class="order-item-meta">× <%= item.getQuantity() %> — ₹<%= String.format("%.2f", item.getItemtotal()) %></span>

        </div>

        <%
            }
        } else {
        %>

        <p>No item details available.</p>

        <%
        }
        %>

    </div>

    <div class="order-total">
        <span>Total Amount</span>
        <strong>₹<%= String.format("%.2f", order.getTotalamount()) %></strong>
    </div>

</div>

					<!-- Order Footer -->
					<div class="order-card-footer">

						<div class="order-payment">

							<span>Payment:</span> <strong> <%=order.getPaymentmethod()%>
							</strong>

						</div>

						<div class="order-actions">

							<a href="<%=request.getContextPath()%>/restaurant-menu?restaurantid=<%=order.getRestaurantid()%>"
								class="btn btn-primary"
								style="color:#ffffff !important; -webkit-text-fill-color:#ffffff !important; text-decoration:none !important;">
								Order Again
							</a>

						</div>

					</div>

				</article>


				<%
				}

				} else {
				%>


				<!-- No Orders -->
				<div class="no-orders">

					<h3>Your order history starts here.</h3>

					<p>When you place an order, its status and details will appear here.</p>

					<a href="<%=request.getContextPath()%>/restaurants"
						class="btn btn-primary"
						style="color:#ffffff !important; -webkit-text-fill-color:#ffffff !important; text-decoration:none !important;">
						Explore Menus
					</a>

				</div>


				<%
				}
				%>

			</div>

		</section>

	</main>


	<%@ include file="/jsp/includes/site-footer.jspf" %>

</body>
</html>
