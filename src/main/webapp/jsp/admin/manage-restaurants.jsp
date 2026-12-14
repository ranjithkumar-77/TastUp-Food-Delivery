
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.model.Restaurant"%>
<%@ page import="com.dao.imp.RestaurantDAOImp"%>

<%@ include file="/jsp/includes/admin-auth.jspf"%>

<%
RestaurantDAOImp restaurantDAO = new RestaurantDAOImp();
List<Restaurant> restaurantList = restaurantDAO.getAllRestaurantsForAdmin();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Restaurants | TastUp</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/admin.css">

<style>
.restaurant-table-container {
	background: white;
	padding: 25px;
	border-radius: 12px;
	margin-top: 25px;
	overflow-x: auto;
}

.restaurant-table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 20px;
}

.restaurant-table th, .restaurant-table td {
	padding: 14px;
	text-align: left;
	border-bottom: 1px solid #eee;
	white-space: nowrap;
}

.restaurant-table th {
	background: #FFF3EA;
	color: #29231F;
}

.status-active {
	color: #16803C;
	font-weight: 600;
}

.status-inactive {
	color: #C0392B;
	font-weight: 600;
}

.action-link {
	color: #C94B0B;
	text-decoration: none;
	font-weight: 600;
	margin-right: 10px;
}

.empty-message {
	text-align: center;
	padding: 25px;
	color: #81766E;
}

.add-button {
	display: inline-block;
	background: #C94B0B;
	color: white;
	padding: 12px 20px;
	text-decoration: none;
	border-radius: 8px;
}

.restaurant-actions {
	display: flex;
	align-items: center;
	gap: 8px;
	white-space: nowrap;
}

.restaurant-actions .action-link {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	min-width: 58px;
	min-height: 36px;
	padding: 8px 11px;
	border: 1px solid #efded2;
	border-radius: 7px;
	background: #fffaf5;
	color: #A93C07;
	font-size: 13px;
	font-weight: 700;
	text-decoration: none;
}

.restaurant-actions .delete-restaurant {
	width: auto;
	min-width: 68px;
	min-height: 36px;
	border: 1px solid #efc4b7;
	background: #fff4ef;
	color: #A93C07;
	cursor: pointer;
}

.restaurant-actions .action-link:hover,
.restaurant-actions .delete-restaurant:hover {
	border-color: #dc9a70;
	background: #fff0e5;
}
</style>
</head>

<body>

	<div class="admin-layout">

		<%@ include file="/jsp/includes/admin-sidebar.jspf"%>

		<main class="admin-main">

			<%@ include file="/jsp/includes/admin-navbar.jspf"%>

			<section class="admin-content">

				<h1>Restaurant Management</h1>
				<p>Manage all restaurants registered in TastUp.</p>

				<div class="admin-page-actions">
					<a class="add-button"
						href="<%=request.getContextPath()%>/jsp/admin/add-restaurant.jsp">
						+ Add Restaurant </a>
				</div>

				<div class="restaurant-table-container">

					<h3>Restaurant List</h3>

					<table class="restaurant-table">

						<thead>
							<tr>
								<th>ID</th>
								<th>Name</th>
								<th>Cuisine</th>
								<th>Delivery Time</th>
								<th>Address</th>
								<th>Rating</th>
								<th>Status</th>
								<th>Actions</th>
							</tr>
						</thead>

						<tbody>

							<%
							if (restaurantList != null && !restaurantList.isEmpty()) {
								for (Restaurant rest : restaurantList) {
							%>

							<tr>
								<td><%=rest.getRestaurantID()%></td>

								<td><%=rest.getName()%></td>

								<td><%=rest.getCuisineType()%></td>

								<td><%=rest.getDeliveryTime()%> min</td>

								<td><%=rest.getAddress()%></td>

								<td><%=rest.getRating()%></td>

								<td>
									<%
									if (rest.isIsActive()) {
									%> <span class="status-active">Active</span>
									<%
									} else {
									%> <span class="status-inactive">Inactive</span> <%
 }
 %>
								</td>

								<td>
									<div class="restaurant-actions">
										<a class="action-link"
											href="<%=request.getContextPath()%>/jsp/admin/edit-restaurant.jsp?id=<%=rest.getRestaurantID()%>">
											Edit
										</a>

										<form action="<%=request.getContextPath()%>/deleteRestaurant"
											method="post"
											onsubmit="return confirm('Are you sure you want to delete this restaurant?');">

											<input type="hidden" name="id"
												value="<%=rest.getRestaurantID()%>">

											<button type="submit" class="delete-restaurant">
												Delete
											</button>
										</form>
									</div>
								</td>
							</tr>

							<%
							}
							} else {
							%>

							<tr>
								<td colspan="8" class="empty-message">No restaurants found.
								</td>
							</tr>

							<%
							}
							%>

						</tbody>

					</table>

				</div>

			</section>

		</main>

	</div>

</body>
</html>
