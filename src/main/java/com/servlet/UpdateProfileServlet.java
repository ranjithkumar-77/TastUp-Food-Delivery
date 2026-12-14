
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

@WebServlet("/update-profile")
public class UpdateProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/jsp/signup.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");

        if (name == null || name.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || phone == null || phone.trim().isEmpty()) {

            resp.sendRedirect(req.getContextPath()
                    + "/jsp/profile.jsp?status=invalid");
            return;
        }

        user.setName(name.trim());
        user.setEmail(email.trim());
        user.setPhone(phone.trim());

        UserDAOImp userDAO = new UserDAOImp();
        userDAO.updateUser(user);

        // Update the session with the modified user
        session.setAttribute("user", user);

        resp.sendRedirect(req.getContextPath()
                + "/jsp/profile.jsp?status=success");
    }
}
