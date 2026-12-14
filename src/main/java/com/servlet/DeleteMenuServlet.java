
package com.servlet;

import java.io.IOException;

import com.dao.imp.MenuDAOImp;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/deleteMenu")
public class DeleteMenuServlet extends HttpServlet {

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
            int menuID = Integer.parseInt(req.getParameter("id"));

            MenuDAOImp menuDAO = new MenuDAOImp();
            menuDAO.deleteMenu(menuID);

        } catch (NumberFormatException e) {
            resp.sendRedirect(
                req.getContextPath() + "/jsp/admin/manage-menu.jsp"
            );
            return;
        }
        resp.sendRedirect(
            req.getContextPath() + "/jsp/admin/manage-menu.jsp"
        );
    }
}
