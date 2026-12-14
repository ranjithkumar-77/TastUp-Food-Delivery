
package com.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/verify-otp")
public class VerifyOTPServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null) {
            resp.sendRedirect(
                req.getContextPath() + "/jsp/forgot-password.jsp");
            return;
        }

        String enteredOTP = req.getParameter("otp");

        String sessionOTP =
            (String) session.getAttribute("resetOTP");

        Long expiryTime =
            (Long) session.getAttribute("resetOTPExpiry");

        Integer userId =
            (Integer) session.getAttribute("resetUserId");

        if (enteredOTP == null
                || sessionOTP == null
                || expiryTime == null
                || userId == null) {

            resp.sendRedirect(
                req.getContextPath() + "/jsp/forgot-password.jsp");
            return;
        }

        if (System.currentTimeMillis() > expiryTime) {

            session.removeAttribute("resetOTP");
            session.removeAttribute("resetOTPExpiry");
            session.removeAttribute("resetUserId");

            resp.sendRedirect(
                req.getContextPath()
                + "/jsp/forgot-password.jsp?error=expired");
            return;
        }

        if (enteredOTP.trim().equals(sessionOTP)) {

            session.setAttribute("otpVerified", true);

            resp.sendRedirect(
                req.getContextPath() + "/jsp/reset-password.jsp");

        } else {

            resp.sendRedirect(
                req.getContextPath()
                + "/jsp/verify-otp.jsp?error=invalid");
        }
    }
}
