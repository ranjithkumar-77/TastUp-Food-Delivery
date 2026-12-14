
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.model.Menu"%>
<%@ page import="com.model.Restaurant"%>

<%
List<Menu> allMenuDAOImp = (List<Menu>) request.getAttribute("allMenuDAOImp");

if (allMenuDAOImp == null) {
	allMenuDAOImp = new java.util.ArrayList<>();
}

String contextPath = request.getContextPath();

Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Restaurant Menu - TastUp</title>

<link rel="stylesheet" href="<%=contextPath%>/css/menu.css">
<link rel="stylesheet" href="<%=contextPath%>/css/site-shell.css">
</head>

<body>

	<%@ include file="/jsp/includes/site-header.jspf" %>


	<main>

		<!-- RESTAURANT BANNER -->

		<section class="menu-banner">

			<div class="container menu-banner-content">

				<div class="menu-breadcrumb">
					<a href="<%=contextPath%>/home">Home</a> <span>›</span> <a
						href="<%=contextPath%>/restaurants">Restaurants</a> <span>›</span>

					<span> <%=restaurant != null ? restaurant.getName() : "Restaurant Menu"%>
					</span>
				</div>


				<div class="menu-banner-details">

					<div class="menu-banner-text">

						<span class="eyebrow"> WELCOME TO <%=restaurant != null ? restaurant.getName() : "TASTUP"%>
						</span>

						<h1>Find something delicious.</h1>

						<p>Browse the menu and add your favorites to the cart.</p>

						<div class="menu-restaurant-details">

							<span> 🍛 <%=restaurant != null ? restaurant.getCuisineType() : "Delicious Food"%>
							</span> <span> ⭐ <%=restaurant != null ? restaurant.getRating() : "4.5"%>
								Rating
							</span> <span> 🕒 <%=restaurant != null ? restaurant.getDeliveryTime() : "30"%>
								min Delivery
							</span>

						</div>

					</div>


					<div class="menu-banner-image">

						<img
							src="https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=700"
							alt="Restaurant food">

					</div>

				</div>

			</div>

		</section>


		<!-- MENU CATEGORY NAVIGATION -->

		<section class="menu-category-nav">

			<div class="container">

				<div class="menu-category-list">

					<a href="#all" class="category-link active"> All Items </a> <a
						href="#main-course" class="category-link"> Main Course </a> <a
						href="#breads" class="category-link"> Breads </a> <a
						href="#desserts" class="category-link"> Desserts </a>

				</div>

			</div>

		</section>


		<!-- DYNAMIC MENU ITEMS -->

		<section class="menu-category-section" id="starters">

			<div class="container">

				<div class="section-heading">

					<span class="section-kicker"> MADE TO BE ENJOYED </span>

					<h2>Choose your dishes</h2>

					<span class="heading-underline"></span>

					<p class="menu-category-description">Add a dish to your cart, then adjust quantities before checkout.</p>

				</div>


				<div class="menu-items-grid" id="menu-items">

					<%
					if (!allMenuDAOImp.isEmpty()) {
					%>

					<%
					for (Menu menu : allMenuDAOImp) {
					%>

					<article class="menu-item-card">

						<div class="menu-item-image">
							<img src="<%=contextPath%>/<%=menu.getImagePath()%>"
								alt="<%=menu.getItemName()%>">
							<span
								class="food-type <%=menu.isIsAvailable() ? "available" : "unavailable"%>">
								<%=menu.isIsAvailable() ? "Available" : "Not Available"%>
							</span>
						</div>

						<div class="menu-item-info">

							<h3><%=menu.getItemName()%></h3>

							<p><%=menu.getDescription()%></p>

							<div class="menu-item-bottom">

								<span class="price"> ₹<%=menu.getPrice()%>
								</span>

								<form action="<%=contextPath%>/callCartServlet" method="post">

									<input type="hidden" name="menuId"
										value="<%=menu.getMenuID()%>"> <input type="hidden"
										name="quantity" value="1"> <input type="hidden"
										name="restaurantid" value="<%=menu.getRestaurantID()%>">

									<input type="hidden" name="action" value="add">

									<button class="add-cart-btn" type="submit"
										<%=!menu.isIsAvailable() ? "disabled" : ""%>>Add +</button>

								</form>

							</div>

						</div>

					</article>

					<%
					}
					%>

					<%
					} else {
					%>

					<div class="no-menu-items">
						<h3>No Menu Items Available</h3>
						<p>This restaurant hasn't added any menu items yet. Please check back later.</p>
					</div>

					<%
					}
					%>

				</div>
			</div>

		</section>


		<!-- BACK TO RESTAURANTS -->

		<section class="menu-bottom">

			<div class="container menu-bottom-content">

				<div>
					<h2>Want to explore more restaurants?</h2>

					<p>Discover more delicious food around you.</p>
				</div>

				<a href="<%=contextPath%>/restaurants" class="button button-primary">
					Back to Restaurants → </a>

			</div>

		</section>

	</main>


	<%@ include file="/jsp/includes/site-footer.jspf" %>

</body>
</html>
