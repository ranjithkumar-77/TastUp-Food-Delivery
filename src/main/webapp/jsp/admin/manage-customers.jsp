
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.model.User" %>
<%@ page import="com.dao.imp.UserDAOImp" %>

<%@ include file="/jsp/includes/admin-auth.jspf" %>

<%
    UserDAOImp userDAO = new UserDAOImp();
    List<User> customers = userDAO.getAllCustomers();
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Manage Customers | TastUp</title>

<link rel="stylesheet"
    href="<%=request.getContextPath()%>/css/admin.css">

<style>
.customer-table-container {
    background: white;
    padding: 25px;
    border-radius: 12px;
    margin-top: 25px;
    overflow-x: auto;
}

.customer-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

.customer-table th,
.customer-table td {
    padding: 14px;
    text-align: left;
    border-bottom: 1px solid #eee5df;
}

.customer-table th {
    background: #fff4eb;
    color: #29231F;
}

.customer-table td {
    color: #554b44;
}

.customer-count {
    color: #81766E;
    margin-top: 8px;
}

.no-customers {
    text-align: center;
    padding: 25px;
    color: #81766E;
}

.view-details-link {
    color: #C94B0B;
    text-decoration: none;
    font-weight: 600;
}

.view-details-link:hover {
    color: #A93C07;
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

            <h1>Customer Management</h1>
            <p>View registered TastUp customers.</p>

            <div class="customer-table-container">

                <h3>All Customers</h3>

                <p class="customer-count">
                    Total Customers:
                    <%= customers.size() %>
                </p>

                <table class="customer-table">

                    <thead>
                        <tr>
                            <th>Customer ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Address</th>
                            <th>Registered Date</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>

                    <% if (customers != null && !customers.isEmpty()) {

                        for (User customer : customers) { %>

                        <tr>

                            <td><%= customer.getId() %></td>

                            <td><%= customer.getName() %></td>

                            <td><%= customer.getEmail() %></td>

                            <td><%= customer.getPhone() %></td>

                            <td><%= customer.getAddress() %></td>

                            <td>
                                <%= customer.getCreateddate() != null
                                    ? customer.getCreateddate()
                                    : "-" %>
                            </td>

                            <td>
                                <a class="view-details-link"
                                   href="<%=request.getContextPath()%>/jsp/admin/customer-details.jsp?id=<%=customer.getId()%>">
                                    View Details
                                </a>
                            </td>

                        </tr>

                    <%  }

                       } else { %>

                        <tr>
                            <td colspan="7" class="no-customers">
                                No customers found.
                            </td>
                        </tr>

                    <% } %>

                    </tbody>

                </table>

            </div>

        </section>

    </main>

</div>

</body>
</html>
