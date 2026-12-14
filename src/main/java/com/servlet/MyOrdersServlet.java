
package com.servlet;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.dao.imp.OrderTableDAOImp;
import com.dao.imp.OrderItemDAOImp;
import com.dao.imp.RestaurantDAOImp;
import com.dao.imp.MenuDAOImp;

import com.model.OrderTable;
import com.model.OrderItem;
import com.model.Restaurant;
import com.model.Menu;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/my-orders")
public class MyOrdersServlet extends HttpServlet {

    private OrderTableDAOImp orderDAO = new OrderTableDAOImp();
    private OrderItemDAOImp orderItemDAO = new OrderItemDAOImp();
    private RestaurantDAOImp restaurantDAO = new RestaurantDAOImp();
    private MenuDAOImp menuDAO = new MenuDAOImp();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/signup.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        int userId = user.getId();

        List<OrderTable> orders = orderDAO.getOrdersByUserId(userId);

        Map<Integer, String> restaurantNames = new HashMap<>();
        Map<Integer, List<OrderItem>> orderItemsMap = new HashMap<>();
        Map<Integer, Menu> menuDetailsMap = new HashMap<>();

        for (OrderTable order : orders) {

            int orderId = order.getOrderid();
            int restaurantId = order.getRestaurantid();

            // Get restaurant name
            Restaurant restaurant = restaurantDAO.getRestaurant(restaurantId);

            if (restaurant != null) {
                restaurantNames.put(orderId, restaurant.getName());
            } else {
                restaurantNames.put(orderId, "Restaurant Not Found");
            }

            // Get items belonging to this order
            List<OrderItem> orderItems =
                    orderItemDAO.getOrderItemsByOrderId(orderId);

            orderItemsMap.put(orderId, orderItems);

            // Get food details for each order item
            for (OrderItem item : orderItems) {

                int menuId = item.getMenuid();

                if (!menuDetailsMap.containsKey(menuId)) {

                    Menu menu = menuDAO.getMenu(menuId);

                    if (menu != null) {
                        menuDetailsMap.put(menuId, menu);
                    }
                }
            }
        }

        request.setAttribute("orders", orders);
        request.setAttribute("restaurantNames", restaurantNames);
        request.setAttribute("orderItemsMap", orderItemsMap);
        request.setAttribute("menuDetailsMap", menuDetailsMap);

        request.getRequestDispatcher("/jsp/my-orders.jsp")
               .forward(request, response);
    }
}
