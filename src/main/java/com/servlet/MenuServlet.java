package com.servlet;

import java.io.IOException;
import java.util.List;
import com.model.*;
import com.dao.imp.MenuDAOImp;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
 
@WebServlet("/restaurant-menu")
public class MenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        MenuDAOImp menuDAOImp = new MenuDAOImp();

        int restaurantid = Integer.parseInt(
            req.getParameter("restaurantid")
        );

        List<Menu> allMenuDAOImp =
            menuDAOImp.getAllMenu(restaurantid);

        req.setAttribute("allMenuDAOImp", allMenuDAOImp);

        RequestDispatcher rd =
            req.getRequestDispatcher("/jsp/restaurant-menu.jsp");

        rd.forward(req, resp);
    }
}