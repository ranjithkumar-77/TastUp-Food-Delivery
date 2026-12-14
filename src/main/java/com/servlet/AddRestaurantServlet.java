
package com.servlet;

import java.io.IOException;

import com.dao.imp.RestaurantDAOImp;
import com.model.Restaurant;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addRestaurant")
public class AddRestaurantServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Admin authorization
        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null ||
            !"Admin".equalsIgnoreCase(
                ((User) session.getAttribute("user")).getRole())) {

            resp.sendRedirect(req.getContextPath() + "/jsp/signin.jsp");
            return;
        }

        try {
            String name = req.getParameter("name");
            String cuisineType = req.getParameter("cuisineType");

            int deliveryTime =
                    Integer.parseInt(req.getParameter("deliveryTime"));

            String address = req.getParameter("address");

            double rating =
                    Double.parseDouble(req.getParameter("rating"));

            boolean isActive =
                    Boolean.parseBoolean(req.getParameter("isActive"));

            String imagePath = req.getParameter("imagePath");

            Restaurant restaurant = new Restaurant(
                    0, name, cuisineType, deliveryTime,
                    address, rating, isActive, imagePath
            );

            RestaurantDAOImp restaurantDAO = new RestaurantDAOImp();
            restaurantDAO.addRestaurant(restaurant);

            resp.sendRedirect(
                    req.getContextPath() + "/jsp/admin/manage-restaurants.jsp"
            );

        } catch (NumberFormatException e) {
            resp.sendRedirect(
                    req.getContextPath() + "/jsp/admin/add-restaurant.jsp"
            );
        }
    }
}
