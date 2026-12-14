package com.servlet;

import java.io.IOException;
import java.util.List;

import com.dao.imp.RestaurantDAOImp;
import com.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/restaurants")
public class RestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {


        RestaurantDAOImp restaurantDAOImp = new RestaurantDAOImp();

        List<Restaurant> allRestaurant =
                restaurantDAOImp.getAllRestaurant();

        req.setAttribute("allRestaurant", allRestaurant);

        RequestDispatcher rd =
                req.getRequestDispatcher("/jsp/restaurants.jsp");

        rd.forward(req, resp);
    }
}
