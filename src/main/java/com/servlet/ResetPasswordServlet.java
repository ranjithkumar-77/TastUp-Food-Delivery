
package com.servlet;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.dao.imp.UserDAOImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/reset-password")
public class ResetPasswordServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null
                || !Boolean.TRUE.equals(
                    session.getAttribute("otpVerified"))
                || session.getAttribute("resetUserId") == null) {

            resp.sendRedirect(
                req.getContextPath() + "/jsp/signin.jsp");
            return;
        }

        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");

        if (password == null || confirmPassword == null
                || password.length() < 8) {

            resp.sendRedirect(
                req.getContextPath()
                + "/jsp/reset-password.jsp?error=invalid");
            return;
        }

        if (!password.equals(confirmPassword)) {

            resp.sendRedirect(
                req.getContextPath()
                + "/jsp/reset-password.jsp?error=mismatch");
            return;
        }

        Integer userId =
            (Integer) session.getAttribute("resetUserId");

        String hashedPassword =
            BCrypt.hashpw(password, BCrypt.gensalt());

        UserDAOImp userDAO = new UserDAOImp();

        boolean updated = userDAO.updatePassword(userId, hashedPassword);

        if (!updated) {
            resp.sendRedirect(
                req.getContextPath()
                + "/jsp/reset-password.jsp?error=failed");
            return;
        }

        session.removeAttribute("resetOTP");
        session.removeAttribute("resetOTPExpiry");
        session.removeAttribute("resetUserId");
        session.removeAttribute("otpVerified");

        resp.sendRedirect(
            req.getContextPath()
            + "/jsp/signin.jsp?reset=success");
    }
}
