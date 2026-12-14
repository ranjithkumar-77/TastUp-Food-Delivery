
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.model.Menu" %>
<%@ page import="com.dao.imp.MenuDAOImp" %>

<%@ include file="/jsp/includes/admin-auth.jspf" %>

<%
    int menuID = 0;
    Menu menu = null;

    try {
        menuID = Integer.parseInt(request.getParameter("id"));

        MenuDAOImp menuDAO = new MenuDAOImp();
        menu = menuDAO.getMenu(menuID);

    } catch (NumberFormatException e) {
        response.sendRedirect(
            request.getContextPath() + "/jsp/admin/manage-menu.jsp"
        );
        return;
    }

    if (menu == null) {
        response.sendRedirect(
            request.getContextPath() + "/jsp/admin/manage-menu.jsp"
        );
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Edit Menu Item | TastUp</title>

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

            <h1>Edit Menu Item</h1>
            <p>Update the food item details below.</p>

            <form class="menu-form"
                action="<%=request.getContextPath()%>/updateMenu"
                method="post">

                <input type="hidden" name="menuID"
                    value="<%=menu.getMenuID()%>">

                <div class="form-group">
                    <label>Restaurant ID</label>

                    <input type="number" name="restaurantID"
                        value="<%=menu.getRestaurantID()%>" readonly>
                </div>

                <div class="form-group">
                    <label>Item Name</label>

                    <input type="text" name="itemName"
                        value="<%=menu.getItemName()%>" required>
                </div>

                <div class="form-group">
                    <label>Description</label>

                    <textarea name="description"><%=menu.getDescription() == null ? "" : menu.getDescription()%></textarea>
                </div>

                <div class="form-group">
                    <label>Price</label>

                    <input type="number" name="price"
                        value="<%=menu.getPrice()%>"
                        min="0" step="0.01" required>
                </div>

                <div class="form-group">
                    <label>Image Path</label>

                    <input type="text" name="imagePath"
                        value="<%=menu.getImagePath() == null ? "" : menu.getImagePath()%>">
                </div>

                <div class="form-group">
                    <label>Availability</label>

                    <select name="isAvailable" required>

                        <option value="true"
                            <%=menu.isIsAvailable() ? "selected" : ""%>>
                            Available
                        </option>

                        <option value="false"
                            <%=!menu.isIsAvailable() ? "selected" : ""%>>
                            Not Available
                        </option>

                    </select>
                </div>

                <div class="form-actions">

                    <button type="submit" class="btn-update">
                        Update Menu Item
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
