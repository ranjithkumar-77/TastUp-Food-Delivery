package com.dao.inter;

import java.util.List;

import com.model.OrderItem;

public interface OrderItemDAO {

	void addOrderItem(OrderItem ord);
	OrderItem getOrderItem(int orderitemid);
    void updateOrderItem(OrderItem ord);
    void deletdOrderItem(int orderitemid);
    List<OrderItem> getAllOrderItem();
    List<OrderItem> getOrderItemsByOrderId(int orderId);
}
