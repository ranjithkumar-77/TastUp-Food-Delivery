
package com.servlet;

import java.io.IOException;
import java.security.SecureRandom;

import com.dao.imp.UserDAOImp;
import com.model.User;
import com.utility.EmailUtility;

import jakarta.mail.MessagingException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");

        if (email == null || email.trim().isEmpty()) {
            resp.sendRedirect(
                req.getContextPath() + "/jsp/forgot-password.jsp");
            return;
        }

        email = email.trim();

        UserDAOImp userDAO = new UserDAOImp();
        User user = userDAO.getUserByEmail(email);

        HttpSession session = req.getSession();

        session.removeAttribute("resetOTP");
        session.removeAttribute("resetOTPExpiry");
        session.removeAttribute("resetUserId");
        session.removeAttribute("otpVerified");

        if (user != null) {

            SecureRandom random = new SecureRandom();

            String otp = String.valueOf(
                100000 + random.nextInt(900000));

            try {
                EmailUtility.sendOTP(email, otp);

                long expiryTime =
                    System.currentTimeMillis() + (5 * 60 * 1000);

                session.setAttribute("resetOTP", otp);
                session.setAttribute("resetOTPExpiry", expiryTime);
                session.setAttribute("resetUserId", user.getId());

                // OTP sent successfully
                resp.sendRedirect(
                    req.getContextPath() + "/jsp/verify-otp.jsp");
                return;

            } catch (MessagingException | IllegalStateException e) {
                if (e instanceof IllegalStateException) {
                    System.err.println("Forgot-password email is not configured.");
                } else {
                    System.err.println("Forgot-password email could not be sent: "
                            + e.getClass().getSimpleName());
                }

                resp.sendRedirect(
                    req.getContextPath()
                    + "/jsp/forgot-password.jsp?error=email_failed");
                return;
            }
        }

        // Generic response for an unregistered email
        resp.sendRedirect(
            req.getContextPath()
            + "/jsp/forgot-password.jsp?submitted=true");
    }
}
