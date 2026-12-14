
package com.servlet;

import java.io.IOException;

import com.dao.imp.UserDAOImp;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/update-address")
public class UpdateAddressServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/jsp/signup.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        String address = req.getParameter("address");

        if (address == null || address.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath()
                    + "/jsp/edit-address.jsp?status=invalid");
            return;
        }

        UserDAOImp userDAO = new UserDAOImp();

        boolean updated = userDAO.updateAddress(user.getId(), address.trim());

        if (updated) {
            user.setAddress(address.trim());
            session.setAttribute("user", user);

            resp.sendRedirect(req.getContextPath()
                    + "/jsp/profile.jsp?address=success");
        } else {
            resp.sendRedirect(req.getContextPath()
                    + "/jsp/edit-address.jsp?status=error");
        }
    }
}