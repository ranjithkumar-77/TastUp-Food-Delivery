
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%@ page import="com.model.User" %>
<%@ page import="com.model.OrderTable" %>
<%@ page import="com.model.Restaurant" %>

<%@ page import="com.dao.imp.UserDAOImp" %>
<%@ page import="com.dao.imp.OrderTableDAOImp" %>
<%@ page import="com.dao.imp.RestaurantDAOImp" %>

<%@ include file="/jsp/includes/admin-auth.jspf" %>

<%
    String customerId = request.getParameter("id");

    User customer = null;
    List<OrderTable> orders = null;

    try {
        if (customerId != null) {
            int id = Integer.parseInt(customerId);

            UserDAOImp userDAO = new UserDAOImp();
            customer = userDAO.getUser(id);

            if (customer != null &&
                "Customer".equalsIgnoreCase(customer.getRole())) {

                OrderTableDAOImp orderDAO = new OrderTableDAOImp();
                orders = orderDAO.getOrdersByUserId(id);

            } else {
                customer = null;
            }
        }
    } catch (NumberFormatException e) {
        customer = null;
    }

    if (customer == null) {
        response.sendRedirect(request.getContextPath()
            + "/jsp/admin/manage-customers.jsp");
        return;
    }

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd-MM-yyyy hh:mm a");

    RestaurantDAOImp restaurantDAO = new RestaurantDAOImp();
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Customer Order History | TastUp</title>

<link rel="stylesheet"
    href="<%=request.getContextPath()%>/css/admin.css?v=20261212-4">

<style>
.order-history-container {
    background: #1c1c1c;
    border: 1px solid #343434;
    color: #ffffff;
    padding: 25px;
    border-radius: 12px;
    margin-top: 25px;
    overflow-x: auto;
}

.order-history-container h3 {
    color: #ffffff;
}

.customer-info {
    margin-top: 10px;
    color: #e5ded7;
}

.order-history-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

.order-history-table th,
.order-history-table td {
    padding: 14px;
    text-align: left;
    border-bottom: 1px solid #343434;
}

.order-history-table th {
    background: #242424;
    color: #ffffff;
}

.order-history-table td {
    color: #f7f4f1;
}

.no-orders {
    text-align: center;
    padding: 25px;
    color: #e5ded7;
}

.back-link {
    display: inline-block;
    margin-top: 20px;
    color: #ff7a32;
    text-decoration: none;
    font-weight: 600;
}

.view-details-link {
    color: #ff7a32;
    text-decoration: none;
    font-weight: 600;
}

.view-details-link:hover {
    color: #ff9a5c;
    text-decoration: underline;
}
</style>

</head>

<body>

<div class="admin-layout">

    <%@ include file="/jsp/includes/admin-sidebar.jspf" %>

    <main class="admin-main">

        <%@ include file="/jsp/includes/admin-navbar.jspf" %>

        <section class="admin-content">

            <h1>Customer Order History</h1>

            <p class="customer-info">
                Customer: <strong><%= customer.getName() %></strong>
                | Email: <%= customer.getEmail() %>
            </p>

            <div class="order-history-container">

                <h3>All Orders</h3>

                <p class="customer-info">
                    Total Orders:
                    <%= orders != null ? orders.size() : 0 %>
                </p>

                <table class="order-history-table">

                    <thead>
                        <tr>
                            <th>Order ID</th>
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

                            Restaurant restaurant =
                                restaurantDAO.getRestaurant(
                                    order.getRestaurantid()
                                );
                    %>

                        <tr>

                            <td>#<%= order.getOrderid() %></td>

                            <td>
                                <%= restaurant != null
                                    ? restaurant.getName()
                                    : "-" %>
                            </td>

                            <td>
                                <%= order.getOrderdate() != null
                                    ? dateFormat.format(order.getOrderdate())
                                    : "-" %>
                            </td>

                            <td>
                                ₹<%= String.format("%.2f",
                                    order.getTotalamount()) %>
                            </td>

                            <td>
                                <%= order.getPaymentmethod() != null
                                    ? order.getPaymentmethod()
                                    : "-" %>
                            </td>

                            <td>
                                <%= order.getStatus() != null
                                    ? order.getStatus()
                                    : "-" %>
                            </td>

                            <td>
                                <a class="view-details-link"
                                   href="<%=request.getContextPath()%>/jsp/admin/order-details.jsp?id=<%=order.getOrderid()%>">
                                    View Order
                                </a>
                            </td>

                        </tr>

                    <%  }

                       } else { %>

                        <tr>
                            <td colspan="7" class="no-orders">
                                No orders found for this customer.
                            </td>
                        </tr>

                    <% } %>

                    </tbody>

                </table>

            </div>

            <a class="back-link"
               href="<%=request.getContextPath()%>/jsp/admin/customer-details.jsp?id=<%=customer.getId()%>">
                &larr; Back to Customer Details
            </a>

        </section>

    </main>

</div>

</body>
</html>
