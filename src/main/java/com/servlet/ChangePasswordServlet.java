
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

@WebServlet("/change-password")
public class ChangePasswordServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/jsp/signup.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        String currentPassword = req.getParameter("currentPassword");
        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmPassword");

        if (currentPassword == null || newPassword == null
                || confirmPassword == null
                || currentPassword.isEmpty()
                || newPassword.isEmpty()
                || confirmPassword.isEmpty()) {

            resp.sendRedirect(req.getContextPath()
                    + "/jsp/change-password.jsp?status=invalid");
            return;
        }

        UserDAOImp userDAO = new UserDAOImp();
        User dbUser = userDAO.getUser(user.getId());

        if (dbUser == null
                || !BCrypt.checkpw(currentPassword, dbUser.getPassword())) {

            resp.sendRedirect(req.getContextPath()
                    + "/jsp/change-password.jsp?status=wrong");
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            resp.sendRedirect(req.getContextPath()
                    + "/jsp/change-password.jsp?status=mismatch");
            return;
        }

        if (newPassword.length() < 8) {
            resp.sendRedirect(req.getContextPath()
                    + "/jsp/change-password.jsp?status=weak");
            return;
        }

        if (BCrypt.checkpw(newPassword, dbUser.getPassword())) {
            resp.sendRedirect(req.getContextPath()
                    + "/jsp/change-password.jsp?status=same");
            return;
        }

        String hashedPassword = BCrypt.hashpw(
                newPassword, BCrypt.gensalt());

        dbUser.setPassword(hashedPassword);

        boolean updated = userDAO.updatePassword(
                user.getId(), hashedPassword);

        if (updated) {
            resp.sendRedirect(req.getContextPath()
                    + "/jsp/profile.jsp?password=success");
        } else {
            resp.sendRedirect(req.getContextPath()
                    + "/jsp/change-password.jsp?status=error");
        }
    }
}