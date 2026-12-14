
package com.dao.imp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.dao.inter.OrderTableDAO;
import com.model.OrderTable;
import com.utility.DBConnection;

public class OrderTableDAOImp implements OrderTableDAO {

   
    @Override
    public int addOrderTable(OrderTable ot) {

        try (Connection connection = DBConnection.getConnection()) {
            return addOrderTable(ot, connection);

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    
    public int addOrderTable(OrderTable ot, Connection connection)
            throws SQLException {

        String QUERY = "INSERT INTO ordertable "
                + "(id, restaurantid, orderdate, totalamount, status, paymentmethod) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (PreparedStatement pst = connection.prepareStatement(
                QUERY, Statement.RETURN_GENERATED_KEYS)) {

            pst.setInt(1, ot.getId());
            pst.setInt(2, ot.getRestaurantid());
            pst.setTimestamp(3,
                    new Timestamp(System.currentTimeMillis()));
            pst.setDouble(4, ot.getTotalamount());
            pst.setString(5, ot.getStatus());
            pst.setString(6, ot.getPaymentmethod());

            pst.executeUpdate();

            try (ResultSet rs = pst.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }

        throw new SQLException("Order ID was not generated.");
    }

    @Override
    public OrderTable getOrderTable(int orderid) {

        String QUERY = "SELECT * FROM ordertable WHERE orderid=?";
        OrderTable ot = null;

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setInt(1, orderid);

            try (ResultSet res = pst.executeQuery()) {
                if (res.next()) {
                    ot = getResultSet(res);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return ot;
    }

    @Override
    public void updateOrderTable(OrderTable ord) {

        String QUERY = "UPDATE ordertable SET totalamount=?, "
                + "status=?, paymentmethod=? WHERE orderid=?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setDouble(1, ord.getTotalamount());
            pst.setString(2, ord.getStatus());
            pst.setString(3, ord.getPaymentmethod());
            pst.setInt(4, ord.getOrderid());

            pst.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteOrderTable(int orderid) {

        String QUERY = "DELETE FROM ordertable WHERE orderid=?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setInt(1, orderid);
            pst.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<OrderTable> getAllOrderTable() {

        String QUERY = "SELECT * FROM ordertable ORDER BY orderdate DESC";

        List<OrderTable> list = new ArrayList<>();

        try (Connection connection = DBConnection.getConnection();
             Statement smt = connection.createStatement();
             ResultSet res = smt.executeQuery(QUERY)) {

            while (res.next()) {
                list.add(getResultSet(res));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public List<OrderTable> getOrdersByUserId(int userId) {

        String QUERY = "SELECT * FROM ordertable "
                + "WHERE id=? ORDER BY orderdate DESC";

        List<OrderTable> list = new ArrayList<>();

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setInt(1, userId);

            try (ResultSet res = pst.executeQuery()) {
                while (res.next()) {
                    list.add(getResultSet(res));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public void updateOrderStatus(int orderid, String status) {

        String QUERY = "UPDATE ordertable SET status=? WHERE orderid=?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setString(1, status);
            pst.setInt(2, orderid);

            int rows = pst.executeUpdate();

            if (rows > 0) {
                System.out.println("Order status updated successfully!");
            } else {
                System.out.println("Order not found!");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static OrderTable getResultSet(ResultSet res)
            throws SQLException {

        int orderid = res.getInt("orderid");
        int id = res.getInt("id");
        int restaurantid = res.getInt("restaurantid");
        Timestamp orderdate = res.getTimestamp("orderdate");
        double totalamount = res.getDouble("totalamount");
        String status = res.getString("status");
        String paymentmethod = res.getString("paymentmethod");

        return new OrderTable(
                orderid,
                id,
                restaurantid,
                orderdate,
                totalamount,
                status,
                paymentmethod
        );
    }
}
