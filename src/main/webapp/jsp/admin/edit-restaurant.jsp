
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.model.Restaurant" %>
<%@ page import="com.dao.imp.RestaurantDAOImp" %>

<%@ include file="/jsp/includes/admin-auth.jspf" %>

<%
    Restaurant restaurant = null;

    String id = request.getParameter("id");

    try {
        if (id != null && !id.trim().isEmpty()) {
            int restaurantID = Integer.parseInt(id);
            RestaurantDAOImp dao = new RestaurantDAOImp();
            restaurant = dao.getRestaurant(restaurantID);
        }
    } catch (NumberFormatException e) {
        restaurant = null;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Restaurant | TastUp</title>

<link rel="stylesheet"
    href="<%=request.getContextPath()%>/css/admin.css">

<style>
.restaurant-form {
    background: white;
    padding: 30px;
    border-radius: 12px;
    max-width: 750px;
    margin-top: 25px;
}

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    margin-bottom: 8px;
    font-weight: 600;
}

.form-group input,
.form-group textarea,
.form-group select {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 7px;
    font-family: inherit;
    font-size: 14px;
}

.form-group textarea {
    resize: vertical;
    min-height: 90px;
}

.form-actions {
    display: flex;
    gap: 12px;
    margin-top: 25px;
}

.btn-update {
    background: #C94B0B;
    color: white;
    border: none;
    padding: 12px 22px;
    border-radius: 7px;
    cursor: pointer;
}

.btn-cancel {
    background: #eee;
    color: #29231F;
    padding: 12px 22px;
    border-radius: 7px;
    text-decoration: none;
}
</style>
</head>

<body>

<div class="admin-layout">

    <%@ include file="/jsp/includes/admin-sidebar.jspf" %>

    <main class="admin-main">

        <%@ include file="/jsp/includes/admin-navbar.jspf" %>

        <section class="admin-content">

            <h1>Edit Restaurant</h1>
            <p>Update the restaurant details below.</p>

            <% if (restaurant == null) { %>

                <p class="admin-error-message">
                    Restaurant not found or invalid restaurant ID.
                </p>

            <% } else { %>

                <form class="restaurant-form"
                      action="<%=request.getContextPath()%>/updateRestaurant"
                      method="post">

                    <input type="hidden" name="restaurantID"
                           value="<%=restaurant.getRestaurantID()%>">

                    <div class="form-group">
                        <label>Restaurant Name</label>
                        <input type="text" name="name"
                               value="<%=restaurant.getName()%>" required>
                    </div>

                    <div class="form-group">
                        <label>Cuisine Type</label>
                        <input type="text" name="cuisineType"
                               value="<%=restaurant.getCuisineType()%>" required>
                    </div>

                    <div class="form-group">
                        <label>Delivery Time (Minutes)</label>
                        <input type="number" name="deliveryTime"
                               value="<%=restaurant.getDeliveryTime()%>"
                               min="1" required>
                    </div>

                    <div class="form-group">
                        <label>Address</label>
                        <textarea name="address" required><%=restaurant.getAddress()%></textarea>
                    </div>

                    <div class="form-group">
                        <label>Rating</label>
                        <input type="number" name="rating"
                               value="<%=restaurant.getRating()%>"
                               min="0" max="5" step="0.1" required>
                    </div>

                    <div class="form-group">
                        <label>Restaurant Status</label>
                        <select name="isActive" required>

                            <option value="true"
                                <%=restaurant.isIsActive() ? "selected" : ""%>>
                                Active
                            </option>

                            <option value="false"
                                <%=!restaurant.isIsActive() ? "selected" : ""%>>
                                Inactive
                            </option>

                        </select>
                    </div>

                    <div class="form-group">
                        <label>Restaurant Image Path</label>
                        <input type="text" name="imagePath"
                               value="<%=restaurant.getImagePath() == null ? "" : restaurant.getImagePath()%>">
                    </div>

                    <div class="form-actions">

                        <button type="submit" class="btn-update">
                            Update Restaurant
                        </button>

                        <a href="<%=request.getContextPath()%>/jsp/admin/manage-restaurants.jsp"
                           class="btn-cancel">
                            Cancel
                        </a>

                    </div>

                </form>

            <% } %>

        </section>

    </main>

</div>

</body>
</html>
