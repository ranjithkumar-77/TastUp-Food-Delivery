
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.model.User"%>
<%@ page import="com.dao.imp.UserDAOImp"%>

<%@ include file="/jsp/includes/admin-auth.jspf"%>

<%
    String customerId = request.getParameter("id");
    User customer = null;

    try {
        if (customerId != null) {
            int id = Integer.parseInt(customerId);
            customer = new UserDAOImp().getUser(id);

            if (customer != null &&
                !"Customer".equalsIgnoreCase(customer.getRole())) {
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
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Customer Details | TastUp</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/admin.css">

<style>
.customer-details-card {
	background: white;
	padding: 25px;
	border-radius: 12px;
	margin-top: 25px;
	max-width: 750px;
}

.customer-detail-row {
	display: flex;
	justify-content: space-between;
	gap: 20px;
	padding: 16px 0;
	border-bottom: 1px solid #eee5df;
}

.customer-detail-row:last-child {
	border-bottom: none;
}

.customer-detail-label {
	color: #81766E;
	font-weight: 600;
}

.customer-detail-value {
	color: #29231F;
	text-align: right;
	overflow-wrap: anywhere;
}

.back-link {
	display: inline-block;
	margin-top: 20px;
	color: #C94B0B;
	text-decoration: none;
	font-weight: 600;
}
</style>
</head>

<body>

	<div class="admin-layout">

		<%@ include file="/jsp/includes/admin-sidebar.jspf"%>

		<main class="admin-main">

			<%@ include file="/jsp/includes/admin-navbar.jspf"%>

			<section class="admin-content">

				<h1>Customer Details</h1>
				<p>View complete customer information.</p>

				<div class="customer-details-card">

					<h3><%= customer.getName() %></h3>

					<div class="customer-detail-row">
						<span class="customer-detail-label">Customer ID</span> <span
							class="customer-detail-value"> <%= customer.getId() %>
						</span>
					</div>

					<div class="customer-detail-row">
						<span class="customer-detail-label">Name</span> <span
							class="customer-detail-value"> <%= customer.getName() %>
						</span>
					</div>

					<div class="customer-detail-row">
						<span class="customer-detail-label">Email</span> <span
							class="customer-detail-value"> <%= customer.getEmail() %>
						</span>
					</div>

					<div class="customer-detail-row">
						<span class="customer-detail-label">Phone</span> <span
							class="customer-detail-value"> <%= customer.getPhone() %>
						</span>
					</div>

					<div class="customer-detail-row">
						<span class="customer-detail-label">Address</span> <span
							class="customer-detail-value"> <%= customer.getAddress() %>
						</span>
					</div>

					<div class="customer-detail-row">
						<span class="customer-detail-label">Registered Date</span> <span
							class="customer-detail-value"> <%= customer.getCreateddate() != null
                            ? customer.getCreateddate() : "-" %>
						</span>
					</div>

					<div class="customer-detail-row">
						<span class="customer-detail-label">Last Login</span> <span
							class="customer-detail-value"> <%= customer.getLastlogindate() != null
                            ? customer.getLastlogindate() : "-" %>
						</span>
					</div>

				</div>
				<a class="back-link"
					href="<%=request.getContextPath()%>/jsp/admin/customer-order-history.jsp?id=<%=customer.getId()%>">
					View Order History </a> <a class="back-link"
					href="<%=request.getContextPath()%>/jsp/admin/manage-customers.jsp">
					&larr; Back to Customers </a>

			</section>

		</main>

	</div>

</body>
</html>
