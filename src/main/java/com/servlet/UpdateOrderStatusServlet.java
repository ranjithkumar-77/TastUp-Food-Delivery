
package com.servlet;

import java.io.IOException;

import com.dao.imp.OrderTableDAOImp;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateOrderStatus")
public class UpdateOrderStatusServlet extends HttpServlet {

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

        try {
            int orderID = Integer.parseInt(req.getParameter("orderID"));
            String status = req.getParameter("status");

            String[] allowedStatuses = {
                "Pending",
                "Confirmed",
                "Preparing",
                "Out for Delivery",
                "Delivered",
                "Cancelled"
            };

            boolean validStatus = false;

            for (String allowed : allowedStatuses) {
                if (allowed.equals(status)) {
                    validStatus = true;
                    break;
                }
            }

            if (validStatus) {
                OrderTableDAOImp orderDAO = new OrderTableDAOImp();
                orderDAO.updateOrderStatus(orderID, status);
            }

            resp.sendRedirect(req.getContextPath()
                + "/jsp/admin/order-details.jsp?id=" + orderID);

        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath()
                + "/jsp/admin/manage-orders.jsp");
        }
    }
}
