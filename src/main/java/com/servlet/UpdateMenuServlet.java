
package com.servlet;

import java.io.IOException;

import com.dao.imp.MenuDAOImp;
import com.model.Menu;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateMenu")
public class UpdateMenuServlet extends HttpServlet {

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
            int menuID =
                Integer.parseInt(req.getParameter("menuID"));

            int restaurantID =
                Integer.parseInt(req.getParameter("restaurantID"));

            String itemName = req.getParameter("itemName");
            String description = req.getParameter("description");

            double price =
                Double.parseDouble(req.getParameter("price"));

            boolean isAvailable =
                Boolean.parseBoolean(req.getParameter("isAvailable"));

            String imagePath = req.getParameter("imagePath");

            Menu menu = new Menu(
                menuID,
                restaurantID,
                itemName,
                description,
                price,
                isAvailable,
                imagePath
            );

            MenuDAOImp menuDAO = new MenuDAOImp();
            menuDAO.updateMenu(menu);

            resp.sendRedirect(
                req.getContextPath() + "/jsp/admin/manage-menu.jsp"
            );

        } catch (NumberFormatException e) {

            resp.sendRedirect(
                req.getContextPath() + "/jsp/admin/manage-menu.jsp"
            );
        }
    }
}
