document.addEventListener("DOMContentLoaded", function () {
    const header = document.querySelector(".app-header");
    const toggle = document.querySelector(".app-menu-toggle");

    if (header && toggle) {
        toggle.addEventListener("click", function () {
            const isOpen = header.classList.toggle("is-open");
            toggle.setAttribute("aria-expanded", String(isOpen));
            toggle.setAttribute("aria-label", isOpen ? "Close navigation" : "Open navigation");
        });

        document.addEventListener("click", function (event) {
            if (!header.contains(event.target)) {
                header.classList.remove("is-open");
                toggle.setAttribute("aria-expanded", "false");
                toggle.setAttribute("aria-label", "Open navigation");
            }
        });

        document.addEventListener("keydown", function (event) {
            if (event.key === "Escape") {
                header.classList.remove("is-open");
                toggle.setAttribute("aria-expanded", "false");
                toggle.setAttribute("aria-label", "Open navigation");
            }
        });
    }

    const searchForm = document.querySelector(".app-search");
    const searchInput = searchForm && searchForm.querySelector("input[name='search']");
    const restaurantCards = Array.from(document.querySelectorAll(".restaurant-card"));

    if (searchForm && searchInput && restaurantCards.length > 0
            && document.querySelector(".all-restaurants-section")) {
        const params = new URLSearchParams(window.location.search);
        const initialQuery = params.get("search") || params.get("category") || "";
        searchInput.value = initialQuery;

        function filterRestaurants() {
            const query = searchInput.value.trim().toLocaleLowerCase();
            let visibleCount = 0;

            restaurantCards.forEach(function (card) {
                const matches = !query || card.textContent.toLocaleLowerCase().includes(query);
                card.hidden = !matches;
                if (matches) {
                    visibleCount += 1;
                }
            });

            let emptyMessage = document.querySelector(".app-search-empty");
            if (visibleCount === 0) {
                if (!emptyMessage) {
                    emptyMessage = document.createElement("p");
                    emptyMessage.className = "app-search-empty";
                    emptyMessage.textContent = "No restaurants match your search. Try another name or cuisine.";
                    const grid = restaurantCards[0].parentElement;
                    grid.insertAdjacentElement("afterend", emptyMessage);
                }
            } else if (emptyMessage) {
                emptyMessage.remove();
            }
        }

        searchForm.addEventListener("submit", function (event) {
            event.preventDefault();
            const query = searchInput.value.trim();
            const url = new URL(searchForm.action, window.location.href);
            if (query) {
                url.searchParams.set("search", query);
            } else {
                url.searchParams.delete("search");
            }
            url.searchParams.delete("category");
            window.history.replaceState({}, "", url);
            filterRestaurants();
        });

        searchInput.addEventListener("input", filterRestaurants);
        if (initialQuery) {
            filterRestaurants();
        }
    }

    const menuCards = Array.from(document.querySelectorAll(".menu-item-card"));
    const menuCategoryLinks = document.querySelectorAll(".menu-category-list .category-link");
    const menuTerms = {
        starters: ["starter", "fries", "wings", "roll", "samosa", "momos", "kebab", "tikka", "vada", "garlic bread"],
        breads: ["naan", "roti", "bread"],
        desserts: ["cake", "cheese cake", "brownie", "ice cream", "jamun", "dessert"]
    };

    if (menuCards.length > 0 && menuCategoryLinks.length > 0) {
        menuCategoryLinks.forEach(function (link) {
            link.addEventListener("click", function (event) {
                event.preventDefault();
                const category = link.getAttribute("href").replace("#", "");

                menuCards.forEach(function (card) {
                    const itemName = card.querySelector(".menu-item-info h3")
                        .textContent.toLocaleLowerCase();
                    const isStarter = menuTerms.starters.some(term => itemName.includes(term));
                    const isBread = menuTerms.breads.some(term => itemName.includes(term));
                    const isDessert = menuTerms.desserts.some(term => itemName.includes(term));
                    const matches = category === "all" ? true
                        : category === "starters" ? isStarter
                        : category === "breads" ? isBread
                        : category === "desserts" ? isDessert
                        : !isStarter && !isBread && !isDessert;

                    card.hidden = !matches;
                });

                menuCategoryLinks.forEach(item => item.classList.toggle("active", item === link));
            });
        });
    }

    const orderCards = Array.from(document.querySelectorAll(".order-card"));
    const orderFilters = document.querySelectorAll(".order-filters .filter-chip");

    if (orderCards.length > 0 && orderFilters.length > 0) {
        function filterOrders(status) {
            orderCards.forEach(function (card) {
                const cardStatus = card.querySelector(".order-status").textContent.trim().toLowerCase();
                card.hidden = status !== "all" && cardStatus !== status.toLowerCase();
            });
        }

        orderFilters.forEach(function (filter) {
            filter.addEventListener("click", function (event) {
                event.preventDefault();
                const status = new URL(filter.href, window.location.href).searchParams.get("status") || "all";
                filterOrders(status);
                orderFilters.forEach(item => item.classList.toggle("active", item === filter));
                const url = new URL(window.location.href);
                if (status === "all") {
                    url.searchParams.delete("status");
                } else {
                    url.searchParams.set("status", status);
                }
                window.history.replaceState({}, "", url);
            });
        });

        const initialStatus = new URLSearchParams(window.location.search).get("status") || "all";
        filterOrders(initialStatus);
        orderFilters.forEach(function (filter) {
            const filterStatus = new URL(filter.href, window.location.href).searchParams.get("status") || "all";
            filter.classList.toggle("active", filterStatus.toLowerCase() === initialStatus.toLowerCase());
        });
    }
});
