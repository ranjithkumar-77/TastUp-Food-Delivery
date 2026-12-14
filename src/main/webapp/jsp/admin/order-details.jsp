
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.model.OrderTable" %>
<%@ page import="com.model.OrderItem" %>
<%@ page import="com.model.User" %>
<%@ page import="com.model.Restaurant" %>
<%@ page import="com.model.Menu" %>
<%@ page import="com.dao.imp.OrderTableDAOImp" %>
<%@ page import="com.dao.imp.OrderItemDAOImp" %>
<%@ page import="com.dao.imp.UserDAOImp" %>
<%@ page import="com.dao.imp.RestaurantDAOImp" %>
<%@ page import="com.dao.imp.MenuDAOImp" %>

<%@ include file="/jsp/includes/admin-auth.jspf" %>

<%
    int orderID = 0;

    try {
        orderID = Integer.parseInt(request.getParameter("id"));
    } catch (NumberFormatException e) {
        response.sendRedirect(request.getContextPath()
            + "/jsp/admin/manage-orders.jsp");
        return;
    }

    OrderTableDAOImp orderDAO = new OrderTableDAOImp();
    OrderItemDAOImp orderItemDAO = new OrderItemDAOImp();
    UserDAOImp userDAO = new UserDAOImp();
    RestaurantDAOImp restaurantDAO = new RestaurantDAOImp();
    MenuDAOImp menuDAO = new MenuDAOImp();

    OrderTable order = orderDAO.getOrderTable(orderID);

    if (order == null) {
        response.sendRedirect(request.getContextPath()
            + "/jsp/admin/manage-orders.jsp");
        return;
    }

    User customer = userDAO.getUser(order.getId());

    Restaurant restaurant =
        restaurantDAO.getRestaurant(order.getRestaurantid());

    List<OrderItem> items =
        orderItemDAO.getOrderItemsByOrderId(orderID);

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd-MM-yyyy hh:mm a");
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Order Details | TastUp</title>

<link rel="stylesheet"
    href="<%=request.getContextPath()%>/css/admin.css">

<style>
.details-card {
    background: #1c1c1c;
    padding: 25px;
    border-radius: 12px;
    margin-top: 25px;
    max-width: 1000px;
}

.detail-row {
    display: flex;
    justify-content: space-between;
    gap: 20px;
    padding: 15px 0;
    border-bottom: 1px solid #eee;
}

.detail-label {
    color: #81766E;
    font-weight: 600;
}

.items-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

.items-table th,
.items-table td {
    padding: 13px;
    text-align: left;
    border-bottom: 1px solid #eee;
}

.items-table th {
    background: #fff4eb;
}

.status-form {
    margin-top: 30px;
}

.status-form label {
    display: block;
    margin-bottom: 8px;
    font-weight: 600;
}

.status-form select {
    padding: 11px;
    border: 1px solid #ddd;
    border-radius: 7px;
    width: 100%;
    max-width: 300px;
}

.btn-update {
    display: block;
    background: #C94B0B;
    color: white;
    border: none;
    padding: 12px 22px;
    border-radius: 7px;
    margin-top: 15px;
    cursor: pointer;
}

.btn-back {
    display: inline-block;
    margin-top: 25px;
    color: #C94B0B;
    text-decoration: none;
    font-weight: 600;
}
</style>

</head>

<body>

<div class="admin-layout">

    <%@ include file="/jsp/includes/admin-sidebar.jspf" %>

    <main class="admin-main">

        <%@ include file="/jsp/includes/admin-navbar.jspf" %>

        <section class="admin-content">

            <h1>Order Details</h1>
            <p>View complete information about this order.</p>

            <div class="details-card">

                <h3>Order Information</h3>

                <div class="detail-row">
                    <span class="detail-label">Order ID</span>
                    <span>#<%=order.getOrderid()%></span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Customer Name</span>
                    <span>
                        <%=customer != null
                            ? customer.getName() : "Customer not found"%>
                    </span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Customer Email</span>
                    <span>
                        <%=customer != null
                            ? customer.getEmail() : "-"%>
                    </span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Restaurant</span>
                    <span>
                        <%=restaurant != null
                            ? restaurant.getName() : "Restaurant not found"%>
                    </span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Order Date</span>
                    <span>
                        <%=order.getOrderdate() != null
                            ? dateFormat.format(order.getOrderdate()) : "-"%>
                    </span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Total Amount</span>
                    <span>
                        ₹<%=String.format("%.2f", order.getTotalamount())%>
                    </span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Payment Method</span>
                    <span>
                        <%=order.getPaymentmethod() != null
                            ? order.getPaymentmethod() : "-"%>
                    </span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Order Status</span>
                    <span>
                        <%=order.getStatus() != null
                            ? order.getStatus() : "-"%>
                    </span>
                </div>

                <!-- Ordered Food Items -->

                <h3 style="margin-top:30px;">Ordered Food Items</h3>

                <div style="overflow-x:auto;">

                    <table class="items-table">

                        <thead>
                            <tr>
                                <th>Menu ID</th>
                                <th>Item Name</th>
                                <th>Quantity</th>
                                <th>Item Total</th>
                            </tr>
                        </thead>

                        <tbody>

                        <% if (items != null && !items.isEmpty()) {

                            for (OrderItem item : items) {

                                Menu menu =
                                    menuDAO.getMenu(item.getMenuid());
                        %>

                            <tr>
                                <td><%=item.getMenuid()%></td>

                                <td>
                                    <%=menu != null
                                        ? menu.getItemName()
                                        : "Item not found"%>
                                </td>

                                <td><%=item.getQuantity()%></td>

                                <td>
                                    ₹<%=String.format("%.2f",
                                        item.getItemtotal())%>
                                </td>
                            </tr>

                        <%
                            }

                        } else {
                        %>

                            <tr>
                                <td colspan="4" style="text-align:center;">
                                    No food items found for this order.
                                </td>
                            </tr>

                        <% } %>

                        </tbody>

                    </table>

                </div>

                <!-- Update Order Status -->

                <div class="status-form">

                    <h3>Update Order Status</h3>

                    <form action="<%=request.getContextPath()%>/updateOrderStatus"
                          method="post">

                        <input type="hidden"
                               name="orderID"
                               value="<%=order.getOrderid()%>">

                        <label>Order Status</label>

                        <select name="status" required>

                            <option value="Pending"
                                <%= "Pending".equals(order.getStatus())
                                    ? "selected" : "" %>>
                                Pending
                            </option>

                            <option value="Confirmed"
                                <%= "Confirmed".equals(order.getStatus())
                                    ? "selected" : "" %>>
                                Confirmed
                            </option>

                            <option value="Preparing"
                                <%= "Preparing".equals(order.getStatus())
                                    ? "selected" : "" %>>
                                Preparing
                            </option>

                            <option value="Out for Delivery"
                                <%= "Out for Delivery".equals(order.getStatus())
                                    ? "selected" : "" %>>
                                Out for Delivery
                            </option>

                            <option value="Delivered"
                                <%="Delivered".equalsIgnoreCase(order.getStatus())
                                    ? "selected" : "" %>>
                                Delivered
                            </option>

                            <option value="Cancelled"
                                <%= "Cancelled".equals(order.getStatus())
                                    ? "selected" : "" %>>
                                Cancelled
                            </option>

                        </select>

                        <button type="submit" class="btn-update">
                            Update Status
                        </button>

                    </form>

                </div>

                <a class="btn-back"
                   href="<%=request.getContextPath()%>/jsp/admin/manage-orders.jsp">
                    ← Back to Orders
                </a>

            </div>

        </section>

    </main>

</div>

</body>
</html>
