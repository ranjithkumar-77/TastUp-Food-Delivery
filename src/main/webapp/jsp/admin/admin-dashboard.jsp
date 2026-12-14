
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%@ page import="com.model.User" %>
<%@ page import="com.model.OrderTable" %>
<%@ page import="com.model.Restaurant" %>
<%@ page import="com.model.Menu" %>

<%@ page import="com.dao.imp.UserDAOImp" %>
<%@ page import="com.dao.imp.OrderTableDAOImp" %>
<%@ page import="com.dao.imp.RestaurantDAOImp" %>
<%@ page import="com.dao.imp.MenuDAOImp" %>

<%@ include file="/jsp/includes/admin-auth.jspf" %>

<%
    UserDAOImp userDAO = new UserDAOImp();
    OrderTableDAOImp orderDAO = new OrderTableDAOImp();
    RestaurantDAOImp restaurantDAO = new RestaurantDAOImp();
    MenuDAOImp menuDAO = new MenuDAOImp();

    int totalCustomers = userDAO.getAllCustomers().size();
    int totalRestaurants =
        restaurantDAO.getAllRestaurantsForAdmin().size();
    int totalMenuItems = menuDAO.getAllMenusForAdmin().size();

    List<OrderTable> allOrders = orderDAO.getAllOrderTable();

    int totalOrders = allOrders.size();

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd-MM-yyyy hh:mm a");

    int recentOrderLimit = Math.min(totalOrders, 5);
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard | TastUp</title>

<link rel="stylesheet"
    href="<%=request.getContextPath()%>/css/admin.css">

<style>

.dashboard-welcome {
    color: #81766E;
    margin-top: 8px;
}

.dashboard-cards {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
    margin-top: 25px;
}

.dashboard-card {
    background: white;
    padding: 22px;
    border-radius: 12px;
    border: 1px solid #eee5df;
}

.dashboard-card h3 {
    color: #81766E;
    font-size: 14px;
    font-weight: 500;
    margin-bottom: 12px;
}

.dashboard-card h2 {
    color: #29231F;
    font-size: 28px;
    margin: 0;
}

.dashboard-card a {
    display: inline-block;
    margin-top: 12px;
    color: #C94B0B;
    text-decoration: none;
    font-size: 13px;
    font-weight: 600;
}

.dashboard-card a:hover {
    color: #A93C07;
    text-decoration: underline;
}

.recent-orders-container {
    background: white;
    padding: 25px;
    border-radius: 12px;
    margin-top: 30px;
    overflow-x: auto;
}

.recent-orders-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

.recent-orders-table th,
.recent-orders-table td {
    padding: 14px;
    text-align: left;
    border-bottom: 1px solid #eee5df;
}

.recent-orders-table th {
    background: #fff4eb;
    color: #29231F;
}

.recent-orders-table td {
    color: #554b44;
}

.view-order-link {
    color: #C94B0B;
    text-decoration: none;
    font-weight: 600;
}

.view-order-link:hover {
    color: #A93C07;
    text-decoration: underline;
}

.no-orders {
    text-align: center;
    padding: 25px;
    color: #81766E;
}

.dashboard-actions {
    margin-top: 25px;
}

.dashboard-actions a {
    display: inline-block;
    margin: 8px 12px 0 0;
    padding: 10px 16px;
    background: #C94B0B;
    color: white;
    text-decoration: none;
    border-radius: 7px;
    font-weight: 600;
}

.dashboard-actions a:hover {
    background: #A93C07;
}

@media (max-width: 1000px) {
    .dashboard-cards {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media (max-width: 600px) {
    .dashboard-cards {
        grid-template-columns: 1fr;
    }
}

</style>

</head>

<body>

<div class="admin-layout">

    <%@ include file="/jsp/includes/admin-sidebar.jspf" %>

    <main class="admin-main">

        <%@ include file="/jsp/includes/admin-navbar.jspf" %>

        <section class="admin-content">

            <h1>Dashboard Overview</h1>

            <p class="dashboard-welcome">
                Welcome to your TastUp administration panel.
            </p>

            <!-- Dashboard Summary Cards -->

            <div class="dashboard-cards">

                <div class="dashboard-card">
                    <h3>Total Customers</h3>
                    <h2><%= totalCustomers %></h2>
                    <a href="<%=request.getContextPath()%>/jsp/admin/manage-customers.jsp">
                        View Customers
                    </a>
                </div>

                <div class="dashboard-card">
                    <h3>Total Restaurants</h3>
                    <h2><%= totalRestaurants %></h2>
                    <a href="<%=request.getContextPath()%>/jsp/admin/manage-restaurants.jsp">
                        Manage Restaurants
                    </a>
                </div>

                <div class="dashboard-card">
                    <h3>Total Menu Items</h3>
                    <h2><%= totalMenuItems %></h2>
                    <a href="<%=request.getContextPath()%>/jsp/admin/manage-menu.jsp">
                        Manage Menu
                    </a>
                </div>

                <div class="dashboard-card">
                    <h3>Total Orders</h3>
                    <h2><%= totalOrders %></h2>
                    <a href="<%=request.getContextPath()%>/jsp/admin/manage-orders.jsp">
                        Manage Orders
                    </a>
                </div>

            </div>

            <!-- Recent Orders -->

            <div class="recent-orders-container">

                <h2>Recent Orders</h2>

                <table class="recent-orders-table">

                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Customer</th>
                            <th>Restaurant</th>
                            <th>Order Date</th>
                            <th>Amount</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>

                    <% if (recentOrderLimit > 0) {

                        for (int i = 0; i < recentOrderLimit; i++) {

                            OrderTable order = allOrders.get(i);

                            User customer = userDAO.getUser(order.getId());

                            Restaurant restaurant =
                                restaurantDAO.getRestaurant(
                                    order.getRestaurantid()
                                );
                    %>

                        <tr>

                            <td>#<%= order.getOrderid() %></td>

                            <td>
                                <%= customer != null
                                    ? customer.getName()
                                    : "-" %>
                            </td>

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
                                <%= order.getStatus() != null
                                    ? order.getStatus()
                                    : "-" %>
                            </td>

                            <td>
                                <a class="view-order-link"
                                   href="<%=request.getContextPath()%>/jsp/admin/order-details.jsp?id=<%=order.getOrderid()%>">
                                    View Order
                                </a>
                            </td>

                        </tr>

                    <%  }

                       } else { %>

                        <tr>
                            <td colspan="7" class="no-orders">
                                No orders available.
                            </td>
                        </tr>

                    <% } %>

                    </tbody>

                </table>

            </div>

            <!-- Quick Actions -->

            <div class="dashboard-actions">

                <h2>Quick Actions</h2>

                <a href="<%=request.getContextPath()%>/jsp/admin/manage-restaurants.jsp">
                    Restaurants
                </a>

                <a href="<%=request.getContextPath()%>/jsp/admin/manage-menu.jsp">
                    Menu
                </a>

                <a href="<%=request.getContextPath()%>/jsp/admin/manage-orders.jsp">
                    Orders
                </a>

                <a href="<%=request.getContextPath()%>/jsp/admin/manage-customers.jsp">
                    Customers
                </a>

            </div>

        </section>

    </main>

</div>

</body>
</html>
