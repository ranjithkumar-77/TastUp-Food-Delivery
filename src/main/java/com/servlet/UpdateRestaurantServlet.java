
package com.servlet;

import java.io.IOException;

import com.dao.imp.RestaurantDAOImp;
import com.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateRestaurant")
public class UpdateRestaurantServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null ||
            !"Admin".equalsIgnoreCase(
                ((com.model.User) session.getAttribute("user")).getRole())) {

            resp.sendRedirect(req.getContextPath() + "/jsp/signin.jsp");
            return;
        }

        try {
            int restaurantID = Integer.parseInt(
                    req.getParameter("restaurantID"));

            String name = req.getParameter("name");
            String cuisineType = req.getParameter("cuisineType");
            int deliveryTime = Integer.parseInt(
                    req.getParameter("deliveryTime"));
            String address = req.getParameter("address");
            double rating = Double.parseDouble(
                    req.getParameter("rating"));
            boolean isActive = Boolean.parseBoolean(
                    req.getParameter("isActive"));
            String imagePath = req.getParameter("imagePath");

            Restaurant restaurant = new Restaurant(
                    restaurantID,
                    name,
                    cuisineType,
                    deliveryTime,
                    address,
                    rating,
                    isActive,
                    imagePath
            );

            RestaurantDAOImp restaurantDAO = new RestaurantDAOImp();
            restaurantDAO.updateRestaurant(restaurant);

            resp.sendRedirect(
                    req.getContextPath()
                    + "/jsp/admin/manage-restaurants.jsp");

        } catch (NumberFormatException e) {
            resp.sendRedirect(
                    req.getContextPath()
                    + "/jsp/admin/manage-restaurants.jsp");
        }
    }
}
