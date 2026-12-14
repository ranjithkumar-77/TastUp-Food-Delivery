
package com.servlet;

import java.io.IOException;

import com.dao.imp.RestaurantDAOImp;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/deleteRestaurant")
public class DeleteRestaurantServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null ||
            !"Admin".equalsIgnoreCase(
                ((User) session.getAttribute("user")).getRole())) {

            resp.sendRedirect(req.getContextPath() + "/jsp/signin.jsp");
            return;
        }

        try {
            int restaurantID = Integer.parseInt(
                    req.getParameter("id"));

            RestaurantDAOImp restaurantDAO = new RestaurantDAOImp();
            restaurantDAO.deleteRestaurant(restaurantID);

        } catch (NumberFormatException e) {
            resp.sendRedirect(
                req.getContextPath() + "/jsp/admin/manage-restaurants.jsp"
            );
            return;
        }

        resp.sendRedirect(
                req.getContextPath() +
                "/jsp/admin/manage-restaurants.jsp");
    }
}
