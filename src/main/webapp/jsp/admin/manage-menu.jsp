
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.model.Menu"%>
<%@ page import="com.dao.imp.MenuDAOImp"%>
<%@ page import="com.model.Restaurant"%>
<%@ page import="com.dao.imp.RestaurantDAOImp"%>

<%@ include file="/jsp/includes/admin-auth.jspf"%>

<%
    MenuDAOImp menuDAO = new MenuDAOImp();
    List<Menu> menuList = menuDAO.getAllMenusForAdmin();

    RestaurantDAOImp restaurantDAO = new RestaurantDAOImp();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Menu | TastUp</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/admin.css">
</head>

<body>

	<div class="admin-layout">

		<%@ include file="/jsp/includes/admin-sidebar.jspf"%>

		<main class="admin-main">

			<%@ include file="/jsp/includes/admin-navbar.jspf"%>

			<section class="admin-content">

				<h1>Menu Management</h1>
				<p>Manage food items available in your restaurants.</p>

				<div class="admin-page-actions">
					<a href="<%=request.getContextPath()%>/jsp/admin/add-menu-item.jsp"
						class="add-button">
						+ Add Menu Item </a>
				</div>

				<div class="menu-table-container">

					<h3>Menu Items</h3>

					<div style="overflow-x: auto; margin-top: 20px;">

						<table class="admin-menu-table">

							<thead>
								<tr>
									<th style="padding: 12px;">ID</th>
									<th style="padding: 12px;">Restaurant</th>
									<th style="padding: 12px;">Item Name</th>
									<th style="padding: 12px;">Price</th>
									<th style="padding: 12px;">Availability</th>
									<th style="padding: 12px;">Actions</th>
								</tr>
							</thead>

							<tbody>

								<%
                                if (menuList != null && !menuList.isEmpty()) {
                                    for (Menu menu : menuList) {

                                        Restaurant restaurant =
                                            restaurantDAO.getRestaurant(menu.getRestaurantID());

                                        String restaurantName = restaurant != null
                                            ? restaurant.getName()
                                            : "Unknown";
                            %>

								<tr style="border-bottom: 1px solid #eee;">

									<td style="padding: 12px;"><%=menu.getMenuID()%></td>

									<td style="padding: 12px;"><%=restaurantName%></td>

									<td style="padding: 12px;"><%=menu.getItemName()%></td>

									<td style="padding: 12px;">₹<%=menu.getPrice()%>
									</td>

									<td style="padding: 12px;"><span
										class="<%=menu.isIsAvailable() ? "menu-status-available" : "menu-status-unavailable"%>">
											<%=menu.isIsAvailable() ? "Available" : "Unavailable"%>
									</span></td>

									<td style="padding: 12px;"><div class="restaurant-actions"><a class="action-link"
										href="<%=request.getContextPath()%>/jsp/admin/edit-menu-item.jsp?id=<%=menu.getMenuID()%>">
											Edit </a>

										<form action="<%=request.getContextPath()%>/deleteMenu"
											method="post" style="display: inline;"
											onsubmit="return confirm('Are you sure you want to delete this menu item?');">

											<input type="hidden" name="id" value="<%=menu.getMenuID()%>">

											<button type="submit" class="action-link"
												style="cursor: pointer;">
												Delete</button>
										</form></div></td>

								</tr>

								<%
                                    }
                                } else {
                            %>

								<tr>
									<td colspan="6" style="padding: 20px; text-align: center;">
										No menu items found.</td>
								</tr>

								<%
                                }
                            %>

							</tbody>

						</table>

					</div>

				</div>

			</section>

		</main>

	</div>

</body>
</html>
