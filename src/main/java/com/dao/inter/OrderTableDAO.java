package com.dao.inter;

import java.util.List;

import com.model.OrderTable;

public interface OrderTableDAO {
  int addOrderTable(OrderTable ot);
  OrderTable getOrderTable(int orderid );
  void updateOrderTable(OrderTable ord);
  void deleteOrderTable(int orderid);
  List<OrderTable> getAllOrderTable();
  List<OrderTable> getOrdersByUserId(int userId);
  void updateOrderStatus(int orderid, String status);
}