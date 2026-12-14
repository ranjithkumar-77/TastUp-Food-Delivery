
package com.dao.imp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.dao.inter.OrderItemDAO;
import com.model.OrderItem;
import com.utility.DBConnection;

public class OrderItemDAOImp implements OrderItemDAO {

  
    @Override
    public void addOrderItem(OrderItem ord) {

        try (Connection connection = DBConnection.getConnection()) {
            addOrderItem(ord, connection);

        } catch (SQLException e) {
            throw new IllegalStateException(
                    "Failed to insert order item.", e
            );
        }
    }

    
    public void addOrderItem(OrderItem ord, Connection connection)
            throws SQLException {

        String QUERY = "INSERT INTO orderitem "
                + "(orderid, quantity, itemtotal, menuid) "
                + "VALUES (?, ?, ?, ?)";

        try (PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setInt(1, ord.getOrderid());
            pst.setInt(2, ord.getQuantity());
            pst.setDouble(3, ord.getItemtotal());
            pst.setInt(4, ord.getMenuid());

            pst.executeUpdate();
        }
    }

    @Override
    public OrderItem getOrderItem(int orderitemid) {

        String QUERY = "SELECT * FROM orderitem WHERE orderitemid=?";
        OrderItem ord = null;

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setInt(1, orderitemid);

            try (ResultSet res = pst.executeQuery()) {
                if (res.next()) {
                    ord = getReultSet(res);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return ord;
    }

    @Override
    public void updateOrderItem(OrderItem ord) {

        String QUERY = "UPDATE orderitem "
                + "SET quantity=?, itemtotal=?, menuid=? "
                + "WHERE orderitemid=?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setInt(1, ord.getQuantity());
            pst.setDouble(2, ord.getItemtotal());
            pst.setInt(3, ord.getMenuid());
            pst.setInt(4, ord.getOrderitemid());

            pst.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deletdOrderItem(int orderitemid) {

        String QUERY = "DELETE FROM orderitem WHERE orderitemid=?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setInt(1, orderitemid);
            pst.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<OrderItem> getAllOrderItem() {

        String QUERY = "SELECT * FROM orderitem";
        List<OrderItem> odi = new ArrayList<>();

        try (Connection connection = DBConnection.getConnection();
             Statement smt = connection.createStatement();
             ResultSet res = smt.executeQuery(QUERY)) {

            while (res.next()) {
                odi.add(getReultSet(res));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return odi;
    }

    public List<OrderItem> getOrderItemsByOrderId(int orderId) {

        String QUERY = "SELECT * FROM orderitem WHERE orderid=?";
        List<OrderItem> list = new ArrayList<>();

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setInt(1, orderId);

            try (ResultSet res = pst.executeQuery()) {
                while (res.next()) {
                    list.add(getReultSet(res));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    public static OrderItem getReultSet(ResultSet res)
            throws SQLException {

        int orderid = res.getInt("orderid");
        int orderitemid = res.getInt("orderitemid");
        int quantity = res.getInt("quantity");
        double itemtotal = res.getDouble("itemtotal");
        int menuid = res.getInt("menuid");

        return new OrderItem(
                orderid,
                orderitemid,
                quantity,
                itemtotal,
                menuid
        );
    }
}
