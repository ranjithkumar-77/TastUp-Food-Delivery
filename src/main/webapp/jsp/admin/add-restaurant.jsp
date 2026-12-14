
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="/jsp/includes/admin-auth.jspf" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Add Restaurant | TastUp</title>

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

            <h1>Add Restaurant</h1>
            <p>Enter the restaurant details below.</p>

            <form class="restaurant-form"
                  action="<%=request.getContextPath()%>/addRestaurant"
                  method="post">

                <div class="form-group">
                    <label>Restaurant Name</label>
                    <input type="text" name="name"
                        placeholder="Enter restaurant name" required>
                </div>

                <div class="form-group">
                    <label>Cuisine Type</label>
                    <input type="text" name="cuisineType"
                        placeholder="Example: Indian, Chinese, Italian"
                        required>
                </div>

                <div class="form-group">
                    <label>Delivery Time (Minutes)</label>
                    <input type="number" name="deliveryTime"
                        placeholder="Enter delivery time"
                        min="1" required>
                </div>

                <div class="form-group">
                    <label>Address</label>
                    <textarea name="address"
                        placeholder="Enter restaurant address"
                        required></textarea>
                </div>

                <div class="form-group">
                    <label>Rating</label>
                    <input type="number" name="rating"
                        placeholder="Enter rating (0 to 5)"
                        min="0" max="5" step="0.1" required>
                </div>

                <div class="form-group">
                    <label>Restaurant Status</label>
                    <select name="isActive" required>
                        <option value="true">Active</option>
                        <option value="false">Inactive</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Restaurant Image Path</label>
                    <input type="text" name="imagePath"
                        placeholder="Enter restaurant image path">
                </div>

                <div class="form-actions">

                    <button type="submit" class="btn-save">
                        Save Restaurant
                    </button>

                    <a href="<%=request.getContextPath()%>/jsp/admin/manage-restaurants.jsp"
                       class="btn-cancel">Cancel</a>

                </div>

            </form>

        </section>

    </main>

</div>

</body>
</html>
