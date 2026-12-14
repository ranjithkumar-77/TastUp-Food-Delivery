
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.model.Restaurant" %>
<%@ page import="com.dao.imp.RestaurantDAOImp" %>

<%@ include file="/jsp/includes/admin-auth.jspf" %>

<%
    RestaurantDAOImp restaurantDAO = new RestaurantDAOImp();
    List<Restaurant> restaurantList =
        restaurantDAO.getAllRestaurantsForAdmin();
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Add Menu Item | TastUp</title>

    <link rel="stylesheet"
        href="<%=request.getContextPath()%>/css/admin.css">

    <style>
        .menu-form {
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

        .btn-save {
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

            <h1>Add Menu Item</h1>
            <p>Enter the food item details below.</p>

            <form class="menu-form"
                action="<%=request.getContextPath()%>/addMenu"
                method="post">

                <div class="form-group">
                    <label>Restaurant</label>

                    <select name="restaurantID" required>
                        <option value="">Select Restaurant</option>

                        <%
                            if (restaurantList != null) {
                                for (Restaurant restaurant : restaurantList) {
                        %>

                        <option value="<%=restaurant.getRestaurantID()%>">
                            <%=restaurant.getName()%>
                        </option>

                        <%
                                }
                            }
                        %>
                    </select>
                </div>

                <div class="form-group">
                    <label>Item Name</label>
                    <input type="text" name="itemName"
                        placeholder="Enter food item name" required>
                </div>

                <div class="form-group">
                    <label>Description</label>
                    <textarea name="description"
                        placeholder="Enter food item description"></textarea>
                </div>

                <div class="form-group">
                    <label>Price</label>
                    <input type="number" name="price"
                        placeholder="Enter price"
                        min="0" step="0.01" required>
                </div>

                <div class="form-group">
                    <label>Image Path</label>
                    <input type="text" name="imagePath"
                        placeholder="Enter food image path">
                </div>

                <div class="form-group">
                    <label>Availability</label>

                    <select name="isAvailable" required>
                        <option value="true">Available</option>
                        <option value="false">Not Available</option>
                    </select>
                </div>

                <div class="form-actions">

                    <button type="submit" class="btn-save">
                        Save Menu Item
                    </button>

                    <a href="<%=request.getContextPath()%>/jsp/admin/manage-menu.jsp"
                        class="btn-cancel">
                        Cancel
                    </a>

                </div>

            </form>

        </section>

    </main>

</div>

</body>
</html>
