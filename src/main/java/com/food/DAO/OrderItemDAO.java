package com.food.DAO;

import java.util.List;

import com.food.model.OrderItem;

public interface OrderItemDAO {
void addOrderItem(OrderItem item);
OrderItem getOrderItem(int orderId);
List<OrderItem> getAllOrders();
void updateOrderItem(OrderItem orderItem);
void deleteOderItem(int orderId);
}
