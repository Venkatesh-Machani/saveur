package com.food.DAO;

import java.util.List;

import com.food.model.Order;

public interface OrderDAO {
void addOrder(Order order);
Order getOrder(int orderId);
List<Order> getAllOrders();
void updateOrder(Order order);
void deleteOder(int id);
int addOrderAndGetKey(Order order);
List<Order> getAllOrdersOfUser(int userId);

}
