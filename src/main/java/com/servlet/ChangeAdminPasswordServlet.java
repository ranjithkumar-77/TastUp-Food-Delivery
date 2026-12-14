
package com.servlet;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.dao.imp.UserDAOImp;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/changeAdminPassword")
public class ChangeAdminPasswordServlet extends HttpServlet {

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

        String currentPassword = req.getParameter("currentPassword");
        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmPassword");

        String profileURL = req.getContextPath()
                + "/jsp/admin/admin-profile.jsp";

        // Validate empty fields
        if (currentPassword == null || newPassword == null ||
            confirmPassword == null ||
            currentPassword.isEmpty() || newPassword.isEmpty() ||
            confirmPassword.isEmpty()) {

            resp.sendRedirect(profileURL + "?passwordError=empty");
            return;
        }

        UserDAOImp userDAO = new UserDAOImp();

        User admin = userDAO.getUser(sessionAdmin.getId());

        if (admin == null ||
            !"Admin".equalsIgnoreCase(admin.getRole())) {

            resp.sendRedirect(req.getContextPath() + "/jsp/signin.jsp");
            return;
        }

        // Debug information
        System.out.println("Admin ID: " + admin.getId());
        System.out.println("Admin Email: " + admin.getEmail());
        System.out.println("Password Hash Length: " +
                admin.getPassword().length());

        boolean passwordMatch = BCrypt.checkpw(
                currentPassword, admin.getPassword());

        System.out.println("Password Match: " + passwordMatch);

        // Verify current password
        if (!passwordMatch) {
            resp.sendRedirect(profileURL + "?passwordError=current");
            return;
        }

        // Check new password confirmation
        if (!newPassword.equals(confirmPassword)) {
            resp.sendRedirect(profileURL + "?passwordError=mismatch");
            return;
        }

        // Check minimum password length
        if (newPassword.length() < 8) {
            resp.sendRedirect(profileURL + "?passwordError=length");
            return;
        }

        // Hash new password
        String hashedPassword = BCrypt.hashpw(
                newPassword, BCrypt.gensalt());

        // Update password in database
        boolean updated = userDAO.updatePassword(
                admin.getId(), hashedPassword);

        if (updated) {
            resp.sendRedirect(profileURL + "?passwordSuccess=changed");
        } else {
            resp.sendRedirect(profileURL + "?passwordError=failed");
        }
    }
}
