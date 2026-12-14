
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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        UserDAOImp userDAOImp = new UserDAOImp();
        User user = userDAOImp.getUserByEmail(email);

        if (user != null && BCrypt.checkpw(password, user.getPassword())) {

            session.setAttribute("user", user);

            System.out.println("Logged-in User ID: " + user.getId());

            if ("Admin".equalsIgnoreCase(user.getRole())) {
                resp.sendRedirect(req.getContextPath() + "/jsp/admin/admin-dashboard.jsp");
            } else {
                resp.sendRedirect(req.getContextPath() + "/home");
            }

        } else {
            resp.sendRedirect(req.getContextPath() + "/jsp/signin.jsp");
        }
    }
}
