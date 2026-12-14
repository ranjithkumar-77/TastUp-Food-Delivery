<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.model.Restaurant" %>

<%
    List<Restaurant> allRestaurant =
        (List<Restaurant>) request.getAttribute("allRestaurant");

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

    <title>TastUp | Restaurants</title>

    <link rel="stylesheet"
          href="<%= contextPath %>/css/style.css">
    <link rel="stylesheet"
          href="<%= contextPath %>/css/site-shell.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">
</head>

<body>

    <%@ include file="/jsp/includes/site-header.jspf" %>


    <main>

        <!-- ================= RESTAURANTS HERO ================= -->

        <section class="restaurants-hero">
            <div class="container">

                <div class="breadcrumb">
                    <a href="<%= contextPath %>/home">Home</a>
                    <span> / </span>
                    <span>Restaurants</span>
                </div>

                <div class="restaurants-hero-content">
                    <div>
                        <p class="section-kicker">FIND YOUR NEXT FAVORITE</p>

                        <h1>Top Restaurants Near You</h1>

                        <p>
                            Discover the best local restaurants and explore their menus.
                        </p>
                    </div>
                </div>

            </div>
        </section>


        <!-- ================= RESTAURANTS SECTION ================= -->

        <section class="all-restaurants-section">

            <div class="container">

                <div class="restaurant-page-heading">

                    <div>
                        <p class="section-kicker">A TABLE OF GREAT CHOICES</p>
                        <h2>Explore menus</h2>
                        <span class="heading-underline"></span>
                    </div>

                    <div class="restaurant-count">
                        <strong><%= allRestaurant.size() %></strong>
                        <span>Restaurants Available</span>
                    </div>

                </div>


                <!-- ================= FILTER SECTION ================= -->

                <div class="restaurant-filter">

                    <div class="filter-heading">
                        <span>Filter Restaurants</span>
                    </div>

                    <div class="filter-options">

                        <a href="<%= contextPath %>/restaurants"
                           class="filter-chip active">
                            All
                        </a>

                        <a href="<%= contextPath %>/restaurants?category=Indian"
                           class="filter-chip">
                            Indian
                        </a>

                        <a href="<%= contextPath %>/restaurants?category=Italian"
                           class="filter-chip">
                            Italian
                        </a>

                        <a href="<%= contextPath %>/restaurants?category=Chinese"
                           class="filter-chip">
                            Chinese
                        </a>

                        <a href="<%= contextPath %>/restaurants?category=Fast%20Food"
                           class="filter-chip">
                            Fast Food
                        </a>

                        <a href="<%= contextPath %>/restaurants?category=Desserts"
                           class="filter-chip">
                            Desserts
                        </a>

                    </div>

                </div>


                <!-- ================= RESTAURANT CARDS ================= -->

                <div class="restaurant-grid">

                    <% if (allRestaurant.isEmpty()) { %>

                        <div class="no-restaurants">
                            <h3>No Restaurants Available</h3>
                            <p>There aren't any restaurants to show right now. Please check back soon.</p>
                        </div>

                    <% } else { %>

                        <% for (Restaurant restaurant : allRestaurant) {
                            String restaurantImagePath = restaurant.getImagePath();
                            if (restaurantImagePath == null || restaurantImagePath.isEmpty()) {
                                restaurantImagePath = "images/pizza-palace.jpg";
                            }
                        %>

                            <article class="restaurant-card"
                                     data-cuisine="<%= restaurant.getCuisineType() != null ? restaurant.getCuisineType().toLowerCase() : "" %>">

                                <a href="<%= contextPath %>/restaurant-menu?restaurantid=<%= restaurant.getRestaurantID() %>"
                                   class="restaurant-image-link">

                                        <img src="<%= contextPath %>/<%= restaurantImagePath %>"
                                             alt="<%= restaurant.getName() %>">

                                    <span class="rating-badge">
                                        ★ <%= restaurant.getRating() %>
                                    </span>

                                </a>


                                <div class="restaurant-info">

                                    <div class="restaurant-title-row">

                                        <h3>
                                            <%= restaurant.getName() %>
                                        </h3>

                                    </div>

                                    <p class="restaurant-type">
                                        <%= restaurant.getCuisineType() %>
                                    </p>

                                    <div class="restaurant-meta">

                                        <span>
                                            ◷ <%= restaurant.getDeliveryTime() %> mins
                                        </span>

                                        <span>
                                            ★ <%= restaurant.getRating() %>
                                        </span>

                                    </div>

                                    <div class="tag-row">
                                        <span>
                                            <%= restaurant.getCuisineType() %>
                                        </span>
                                    </div>

                                    <a href="<%= contextPath %>/restaurant-menu?restaurantid=<%= restaurant.getRestaurantID() %>"
                                       class="view-menu-button">
                                        View Menu
                                    </a>

                                </div>

                            </article>

                        <% } %>

                    <% } %>

                </div>

            </div>

        </section>


        <!-- ================= BOTTOM BANNER ================= -->

        <section class="restaurant-bottom-banner">

            <div class="container">

                <div class="bottom-banner-content">

                    <div>
                        <p class="section-kicker">A LITTLE MORE TO EXPLORE</p>

                        <h2>Looking for something else?</h2>

                        <p>
                            Head back to the home page to explore food by cuisine and see
                            more restaurant picks.
                        </p>
                    </div>

                    <a href="<%= contextPath %>/home"
                       class="banner-button">
                        Back to home
                    </a>

                </div>

            </div>

        </section>

    </main>


    <%@ include file="/jsp/includes/site-footer.jspf" %>

    <script>
    document.addEventListener("DOMContentLoaded", function () {
        const filterChips = Array.from(document.querySelectorAll(".restaurant-filter .filter-chip"));
        const cards = Array.from(document.querySelectorAll(".all-restaurants-section .restaurant-card"));
        const grid = document.querySelector(".all-restaurants-section .restaurant-grid");
        const countEl = document.querySelector(".restaurant-count strong");
        const searchInput = document.querySelector(".app-search input[name='search']");

        if (filterChips.length === 0 || !grid) {
            return;
        }

        const categoryKeywords = {
            "all": [],
            "indian": ["indian", "biryani", "curry", "tandoor", "thali", "masala", "dosa"],
            "italian": ["italian", "pizza", "pasta", "risotto", "lasagna"],
            "chinese": ["chinese", "noodles", "manchurian", "fried rice", "momos", "hakka"],
            "fast food": ["fast food", "burger", "pizza", "sandwich", "fries", "roll", "wrap"],
            "desserts": ["dessert", "desserts", "cake", "ice cream", "bakery", "sweet", "pastry", "brownie"]
        };

        function getCategoryFromLink(link) {
            const url = new URL(link.getAttribute("href"), window.location.href);
            return (url.searchParams.get("category") || "all").trim().toLowerCase();
        }

        function cardMatchesCategory(card, category) {
            if (!category || category === "all") {
                return true;
            }
            const cuisine = (card.getAttribute("data-cuisine") || "").toLowerCase();
            const text = card.textContent.toLowerCase();
            const terms = categoryKeywords[category] || [category];
            return terms.some(function (term) {
                return cuisine.includes(term) || text.includes(term);
            });
        }

        function updateEmptyMessage(visibleCount) {
            let emptyCard = grid.querySelector(".no-restaurants-filtered");
            if (visibleCount === 0 && cards.length > 0) {
                if (!emptyCard) {
                    emptyCard = document.createElement("div");
                    emptyCard.className = "no-restaurants no-restaurants-filtered";
                    emptyCard.innerHTML = "<h3>No Restaurants Found</h3><p>No restaurants match this filter. Try another category.</p>";
                    grid.appendChild(emptyCard);
                }
            } else if (emptyCard) {
                emptyCard.remove();
            }
        }

        function applyCategoryFilter(category) {
            let visibleCount = 0;
            cards.forEach(function (card) {
                const matches = cardMatchesCategory(card, category);
                card.hidden = !matches;
                if (matches) {
                    visibleCount += 1;
                }
            });

            if (countEl) {
                countEl.textContent = String(visibleCount);
            }
            updateEmptyMessage(visibleCount);

            filterChips.forEach(function (chip) {
                chip.classList.toggle("active", getCategoryFromLink(chip) === category);
            });
        }

        filterChips.forEach(function (chip) {
            chip.addEventListener("click", function (event) {
                event.preventDefault();
                const category = getCategoryFromLink(chip);

                if (searchInput) {
                    searchInput.value = "";
                }
                const oldSearchEmpty = document.querySelector(".app-search-empty");
                if (oldSearchEmpty) {
                    oldSearchEmpty.remove();
                }

                const nextUrl = new URL(window.location.href);
                nextUrl.searchParams.delete("search");
                if (category === "all") {
                    nextUrl.searchParams.delete("category");
                } else {
                    nextUrl.searchParams.set("category", category);
                }
                window.history.replaceState({}, "", nextUrl);

                applyCategoryFilter(category);
            });
        });

        const initialCategory = (new URLSearchParams(window.location.search).get("category") || "").trim().toLowerCase();
        if (initialCategory) {
            applyCategoryFilter(initialCategory);
        }

        if (searchInput) {
            searchInput.addEventListener("input", function () {
                const visible = cards.filter(function (card) { return !card.hidden; }).length;
                if (countEl) {
                    countEl.textContent = String(visible);
                }
            });
        }
    });
    </script>

</body>
</html>