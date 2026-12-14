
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

@WebServlet("/updateAdminProfile")
public class UpdateAdminProfileServlet extends HttpServlet {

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

        User sessionAdmin = (User) session.getAttribute("user");

        try {
            int adminId = sessionAdmin.getId();

            String name = req.getParameter("name").trim();
            String email = req.getParameter("email").trim();
            String phone = req.getParameter("phone").trim();
            String address = req.getParameter("address").trim();

            if (name.isEmpty() || email.isEmpty()) {
                resp.sendRedirect(req.getContextPath()
                    + "/jsp/admin/admin-profile.jsp?error=empty");
                return;
            }

            UserDAOImp userDAO = new UserDAOImp();

            // Check whether another account already uses this email
            User existingUser = userDAO.getUserByEmail(email);

            if (existingUser != null && existingUser.getId() != adminId) {
                resp.sendRedirect(req.getContextPath()
                    + "/jsp/admin/admin-profile.jsp?error=email");
                return;
            }

            User admin = userDAO.getUser(adminId);

            if (admin == null ||
                !"Admin".equalsIgnoreCase(admin.getRole())) {
                resp.sendRedirect(req.getContextPath() + "/jsp/signin.jsp");
                return;
            }

            admin.setName(name);
            admin.setEmail(email);
            admin.setPhone(phone);

            userDAO.updateUser(admin);
            userDAO.updateAddress(adminId, address);

            // Refresh session data
            User updatedAdmin = userDAO.getUser(adminId);
            session.setAttribute("user", updatedAdmin);

            resp.sendRedirect(req.getContextPath()
                + "/jsp/admin/admin-profile.jsp?success=updated");

        } catch (Exception e) {
            e.printStackTrace();

            resp.sendRedirect(req.getContextPath()
                + "/jsp/admin/admin-profile.jsp?error=failed");
        }
    }
}
