package com.servlet;

import java.io.IOException;

import java.sql.Connection;

import java.sql.SQLException;

import com.dao.imp.OrderItemDAOImp;

import com.dao.imp.OrderTableDAOImp;

import com.model.Cart;

import com.model.CartItem;

import com.model.OrderItem;

import com.model.OrderTable;

import com.model.User;

import com.utility.DBConnection;

import jakarta.servlet.ServletException;

import jakarta.servlet.annotation.WebServlet;

import jakarta.servlet.http.HttpServlet;

import jakarta.servlet.http.HttpServletRequest;

import jakarta.servlet.http.HttpServletResponse;

import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")

public class CheckOut extends HttpServlet {

    @Override

    protected void doPost(HttpServletRequest req,

            HttpServletResponse resp)

            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        User user = (session != null)

                ? (User) session.getAttribute("user")

                : null;

        if (user == null ||

                !"Customer".equalsIgnoreCase(user.getRole())) {

            resp.sendRedirect(

                    req.getContextPath() + "/jsp/signin.jsp");

            return;

        }

        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.getItem() == null

                || cart.getItem().isEmpty()) {

            resp.sendRedirect(

                    req.getContextPath() + "/jsp/cart.jsp");

            return;

        }

        Integer restaurantId =

                (Integer) session.getAttribute("restaurantid");

        if (restaurantId == null) {

            resp.sendRedirect(

                    req.getContextPath() + "/jsp/restaurants.jsp");

            return;

        }

        String paymentMethod = req.getParameter("paymentMethod");

        if (paymentMethod == null) {
            resp.sendRedirect(req.getContextPath() + "/jsp/checkout.jsp?error=payment");
            return;
        }

        String[] acceptedPayments = {"UPI", "CARD", "NET_BANKING", "COD"};
        boolean validPayment = false;
        for (String accepted : acceptedPayments) {
            if (accepted.equals(paymentMethod)) {
                validPayment = true;
                break;
            }
        }

        if (!validPayment) {
            resp.sendRedirect(req.getContextPath() + "/jsp/checkout.jsp?error=payment");
            return;
        }

        int userId = user.getId();

        int restaurantid = restaurantId;

        double itemTotal = 0;

        double cgst;

        double sgst;

        double deliveryCharge = 30;

        double discount = 10;

        double grandTotal;

        for (CartItem cartItem : cart.getItem().values()) {

            double itemtotal =

                    cartItem.getPrice() * cartItem.getQuantity();

            itemTotal += itemtotal;

        }

        cgst = itemTotal * 0.025;

        sgst = itemTotal * 0.025;

        grandTotal = itemTotal + cgst + sgst

                + deliveryCharge - discount;

        OrderTable orderTable = new OrderTable(

                userId,

                restaurantid,

                grandTotal,

                "Pending",

                paymentMethod

        );

        OrderTableDAOImp orderTableDAO =

                new OrderTableDAOImp();

        OrderItemDAOImp orderItemDAO =

                new OrderItemDAOImp();

        int orderid;

        // Start database transaction

        try (Connection connection = DBConnection.getConnection()) {

            connection.setAutoCommit(false);

            try {

                // Insert order header

                orderid = orderTableDAO.addOrderTable(

                        orderTable, connection);

                // Insert all order items

                for (CartItem cartItem : cart.getItem().values()) {

                    int menuid = cartItem.getMenuID();

                    int quantity = cartItem.getQuantity();

                    double itemtotal =

                            cartItem.getPrice() * quantity;

                    OrderItem orderItem = new OrderItem(

                            orderid,

                            quantity,

                            itemtotal,

                            menuid

                    );

                    orderItemDAO.addOrderItem(

                            orderItem, connection);

                }

                // Save all changes

                connection.commit();

            } catch (SQLException e) {

                // Undo all changes if anything fails

                connection.rollback();

                throw e;

            }

        } catch (SQLException e) {

            e.printStackTrace();

            resp.sendRedirect(

                    req.getContextPath()

                    + "/jsp/checkout.jsp?error=order_failed");

            return;

        }

        // Clear cart only after successful transaction

        session.removeAttribute("cart");

        session.removeAttribute("restaurantid");

        req.setAttribute("orderId", orderid);

        req.setAttribute("totalAmount", grandTotal);

        req.setAttribute("paymentMethod", paymentMethod);

        req.setAttribute("orderStatus", "Pending");

        req.setAttribute("orderDate", new java.util.Date());

        req.getRequestDispatcher(

                "/jsp/order-confirmation.jsp")

                .forward(req, resp);

    }

}