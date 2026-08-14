package com.food.model;

public class OrderItem {
private int orderItemId;
private int orderId;
private int menuId;
private int quantity;
private double itemTotal;
/**
 * @param orderItemId
 * @param orderId
 * @param menuId
 * @param quantity
 * @param itemTotal
 */
public OrderItem(int orderItemId, int orderId, int menuId, int quantity, double itemTotal) {
	super();
	this.orderItemId = orderItemId;
	this.orderId = orderId;
	this.menuId = menuId;
	this.quantity = quantity;
	this.itemTotal = itemTotal;
}
/**
 * @param orderId
 * @param menuId
 * @param quantity
 * @param itemTotal
 */
public OrderItem(int orderId, int menuId, int quantity, double itemTotal) {
	super();
	this.orderId = orderId;
	this.menuId = menuId;
	this.quantity = quantity;
	this.itemTotal = itemTotal;
}
/**
 * @return the orderItemId
 */
public int getOrderItemId() {
	return orderItemId;
}
/**
 * @param orderItemId the orderItemId to set
 */
public void setOrderItemId(int orderItemId) {
	this.orderItemId = orderItemId;
}
/**
 * @return the orderId
 */
public int getOrderId() {
	return orderId;
}
/**
 * @param orderId the orderId to set
 */
public void setOrderId(int orderId) {
	this.orderId = orderId;
}
/**
 * @return the menuId
 */
public int getMenuId() {
	return menuId;
}
/**
 * @param menuId the menuId to set
 */
public void setMenuId(int menuId) {
	this.menuId = menuId;
}
/**
 * @return the quantity
 */
public int getQuantity() {
	return quantity;
}
/**
 * @param quantity the quantity to set
 */
public void setQuantity(int quantity) {
	this.quantity = quantity;
}
/**
 * @return the itemTotal
 */
public double getItemTotal() {
	return itemTotal;
}
/**
 * @param itemTotal the itemTotal to set
 */
public void setItemTotal(double itemTotal) {
	this.itemTotal = itemTotal;
}


}
