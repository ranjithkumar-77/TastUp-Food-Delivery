
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.model.OrderTable" %>
<%@ page import="com.model.User" %>
<%@ page import="com.model.Restaurant" %>
<%@ page import="com.dao.imp.OrderTableDAOImp" %>
<%@ page import="com.dao.imp.UserDAOImp" %>
<%@ page import="com.dao.imp.RestaurantDAOImp" %>

<%@ include file="/jsp/includes/admin-auth.jspf" %>

<%
    OrderTableDAOImp orderDAO = new OrderTableDAOImp();
    UserDAOImp userDAO = new UserDAOImp();
    RestaurantDAOImp restaurantDAO = new RestaurantDAOImp();

    List<OrderTable> orders = orderDAO.getAllOrderTable();

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd-MM-yyyy hh:mm a");
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Manage Orders | TastUp</title>

<link rel="stylesheet"
    href="<%=request.getContextPath()%>/css/admin.css">
</head>

<body>

<div class="admin-layout">

    <%@ include file="/jsp/includes/admin-sidebar.jspf" %>

    <main class="admin-main">

        <%@ include file="/jsp/includes/admin-navbar.jspf" %>

        <section class="admin-content">

            <h1>Order Management</h1>
            <p>View and manage customer orders.</p>

            <div class="manage-orders-panel">

                <h3>All Orders</h3>

                <div style="overflow-x:auto; margin-top:20px;">

                    <table class="admin-table">

                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Customer</th>
                                <th>Restaurant</th>
                                <th>Order Date</th>
                                <th>Total Amount</th>
                                <th>Payment</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>

                        <tbody>

                        <% if (orders != null && !orders.isEmpty()) {
                            for (OrderTable order : orders) {

                                User customer =
                                    userDAO.getUser(order.getId());

                                Restaurant restaurant =
                                    restaurantDAO.getRestaurant(
                                        order.getRestaurantid()
                                    );
                        %>

                            <tr>

                                <td>#<%=order.getOrderid()%></td>

                                <td>
                                    <%= customer != null
                                        ? customer.getName()
                                        : "Customer not found" %>
                                </td>

                                <td>
                                    <%= restaurant != null
                                        ? restaurant.getName()
                                        : "Restaurant not found" %>
                                </td>

                                <td>
                                    <%= order.getOrderdate() != null
                                        ? dateFormat.format(
                                            order.getOrderdate())
                                        : "-" %>
                                </td>

                                <td>
                                    ₹<%=String.format("%.2f",
                                        order.getTotalamount())%>
                                </td>

                                <td>
                                    <%=order.getPaymentmethod()%>
                                </td>

                                <td>
                                    <%=order.getStatus()%>
                                </td>

                                <td>
                                    <a class="action-link"
                                       href="<%=request.getContextPath()%>/jsp/admin/order-details.jsp?id=<%=order.getOrderid()%>">
                                        View Details
                                    </a>
                                </td>

                            </tr>

                        <%
                            }
                        } else {
                        %>

                            <tr>
                                <td colspan="8"
                                    style="text-align:center;">
                                    No orders found.
                                </td>
                            </tr>

                        <% } %>

                        </tbody>

                    </table>

                </div>

            </div>

        </section>

    </main>

</div>

</body>
</html>
