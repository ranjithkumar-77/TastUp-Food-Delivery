
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.model.Restaurant"%>

<%
List<Restaurant> allRestaurant = (List<Restaurant>) request.getAttribute("allRestaurant");

if (allRestaurant == null) {
	allRestaurant = new java.util.ArrayList<>();
}

String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>TastUp | Delicious Food, Delivered to Your Door</title>

<link rel="stylesheet" href="<%=contextPath%>/css/style.css">
<link rel="stylesheet" href="<%=contextPath%>/css/site-shell.css">

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap"
	rel="stylesheet">
</head>
<body>

	<%@ include file="/jsp/includes/site-header.jspf" %>

	<main>

		<!-- ================= HERO ================= -->
		<section class="hero">
			<div class="container hero-inner">

				<div class="hero-copy">
					<p class="eyebrow">GOOD FOOD FROM LOCAL FAVORITES</p>

					<h1>
						Delicious Food<br> <span>Delivered to Your Door</span>
					</h1>

					<p class="hero-description">
						Explore local restaurants, find a meal you love, and have it
						delivered to your door.
					</p>

					<div class="hero-buttons">
						<a href="<%=contextPath%>/restaurants"
							class="button button-primary hero-order"> <span>♨</span>
							Order Now <span class="button-arrow">→</span>
						</a> <a href="<%=contextPath%>/restaurants" class="text-button">
							Explore Restaurants <span>→</span>
						</a>
					</div>
				</div>

				<div class="hero-visual">
					<div class="hero-orange-shape"></div>

					<img class="hero-food-image"
						src="https://images.openai.com/static-rsc-4/IYb6__IVBol5jG_vf27y8AVspiLuarpzArm9wVccs1vEG0-qqh4PgpKG7KfjEhfJ4_lkdFQ8MTQV6r7asWyUwW9QuFtn0MxsNgvfw44XteWNiNvNIwY7NkvaLC891MwkAA_ejNGOXnTg8CsE2bGjSa6qh3FFm8gCXU4IMncT034?purpose=inline">

					<div class="hero-sticker">
						<span class="sticker-icon">✦</span> <span>Good Food,<br>
							<strong>Good Mood!</strong></span>
					</div>

					<span class="food-doodle doodle-one">✧</span> <span
						class="food-doodle doodle-two">⌁</span>
				</div>

			</div>
		</section>

		<!-- ================= CUISINE CATEGORIES ================= -->
		<section class="cuisine-section">
			<div class="container cuisine-grid">

				<a href="<%=contextPath%>/restaurants?category=pizza"
					class="cuisine-card"> <img
					src="https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=240&q=85"
					alt="Pizza"> <span>Pizza</span>
				</a> <a href="<%=contextPath%>/restaurants?category=burger"
					class="cuisine-card"> <img
					src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=240&q=85"
					alt="Burger"> <span>Burger</span>
				</a> <a href="<%=contextPath%>/restaurants?category=biryani"
					class="cuisine-card"> <img
					src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSp-DuY3qT8mhgqzFDR6rS4VjcnV8njzcHdHgU5Ee7gjQ&s=10"
					alt="Biryani"> <span>Biryani</span>
				</a> <a href="<%=contextPath%>/restaurants?category=noodles"
					class="cuisine-card"> <img
					src="https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=240&q=85"
					alt="Noodles"> <span>Noodles</span>
				</a> <a href="<%=contextPath%>/restaurants?category=north-indian"
					class="cuisine-card"> <img
					src="https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=240&q=85"
					alt="North Indian food"> <span>North Indian</span>
				</a> <a href="<%=contextPath%>/restaurants?category=sandwich"
					class="cuisine-card"> <img
					src="https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=240&q=85"
					alt="Sandwich"> <span>Sandwich</span>
				</a> <a href="<%=contextPath%>/restaurants?category=chinese"
					class="cuisine-card"> <img
					src="https://images.unsplash.com/photo-1525755662778-989d0524087e?auto=format&fit=crop&w=240&q=85"
					alt="Chinese food"> <span>Chinese</span>
				</a> <a href="<%=contextPath%>/restaurants?category=desserts"
					class="cuisine-card"> <img
					src="https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=240&q=85"
					alt="Dessert"> <span>Desserts</span>
				</a> <a href="<%=contextPath%>/restaurants?category=drinks"
					class="cuisine-card"> <img
					src="https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=240&q=85"
					alt="Cold drink"> <span>Drinks</span>
				</a> <a href="<%=contextPath%>/restaurants"
					class="cuisine-card cuisine-more"> <span class="more-icon">•••</span>
					<span>More</span>
				</a>

			</div>
		</section>

		<!-- ================= POPULAR RESTAURANTS ================= -->
		<section class="restaurants-section">
			<div class="container">

				<div class="section-heading">
					<div>
						<p class="section-kicker">A GOOD PLACE TO START</p>
						<h2>Restaurants to explore</h2>
						<span class="heading-underline"></span>
					</div>

					<a href="<%=contextPath%>/restaurants" class="view-all"> View
						All Restaurants <span>→</span>
					</a>
				</div>

				<div class="restaurant-grid">

					<%
					int count = 0;

					for (Restaurant restaurant : allRestaurant) {
						if (count == 4) {
							break;
						}

						count++;

						String imagePath = restaurant.getImagePath();
						if (imagePath == null || imagePath.isEmpty()) {
							imagePath = "images/pizza-palace.jpg";
						}
					%>

					<article class="restaurant-card">

						<a
							href="<%=contextPath%>/restaurant-menu?restaurantid=<%=restaurant.getRestaurantID()%>"
							class="restaurant-image-link">
							<img src="<%=contextPath%>/<%=imagePath%>"
								alt="<%=restaurant.getName()%>">
							<span
							class="discount-badge">Popular</span> <span class="rating-badge">
								★ <%=restaurant.getRating()%>
						</span>
						</a>

						<div class="restaurant-info">

							<div class="restaurant-title-row">
								<h3><%=restaurant.getName()%></h3>
							</div>

							<p class="restaurant-type">
								<%=restaurant.getCuisineType()%>
							</p>

							<div class="restaurant-meta">
								<span>◷ <%=restaurant.getDeliveryTime()%> mins
								</span> <span><%=restaurant.getAddress()%></span>
							</div>

							<div class="tag-row">
								<span><%=restaurant.getCuisineType()%></span>
							</div>

						</div>
					</article>

					<%
					}
					%>

				</div>
			</div>
		</section>

		<!-- ================= SERVICE BENEFITS ================= -->
		<section class="benefits-section">
			<div class="container benefits-bar">

				<div class="benefit-item">
					<span class="benefit-icon">🛵</span>
					<div>
						<h3>Easy ordering</h3>
						<p>Find a meal in a few steps</p>
					</div>
				</div>

				<div class="benefit-divider"></div>

				<div class="benefit-item">
					<span class="benefit-icon">⬟</span>
					<div>
						<h3>Payment options</h3>
						<p>Choose at checkout</p>
					</div>
				</div>

				<div class="benefit-divider"></div>

				<div class="benefit-item">
					<span class="benefit-icon">◉</span>
					<div>
						<h3>Need a hand?</h3>
						<p>We're here to help with your order</p>
					</div>
				</div>

				<div class="benefit-divider"></div>

				<div class="benefit-item">
					<span class="benefit-icon">🎁</span>
					<div>
						<h3>Try something new</h3>
						<p>Discover a new favorite today</p>
					</div>
				</div>

			</div>
		</section>

	</main>

	<%@ include file="/jsp/includes/site-footer.jspf" %>

</body>
</html>
