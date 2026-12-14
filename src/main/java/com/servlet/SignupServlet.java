
package com.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import org.mindrot.jbcrypt.BCrypt;

import com.dao.imp.UserDAOImp;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/signupServlet")
public class SignupServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String role = req.getParameter("role");
        String password = req.getParameter("password");
        String address = req.getParameter("address");

        String hashpw = BCrypt.hashpw(password, BCrypt.gensalt(15));

        User user = new User(name, email, hashpw, phone, address, role);

        UserDAOImp userDAOImp = new UserDAOImp();
        int i = userDAOImp.addUser(user);

        if (i > 0) {
            resp.sendRedirect(req.getContextPath() + "/jsp/signin.jsp");
        } else {
            PrintWriter out = resp.getWriter();
            out.println("Invalid Try again");
            resp.sendRedirect(req.getContextPath() + "/jsp/signup.jsp");
        }
    }
}
