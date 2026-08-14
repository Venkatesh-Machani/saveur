package com.food.model;

import java.sql.Date;
import java.sql.Timestamp;

public class Order {
private int orderId;
private int userId;
private int resId;
private  Timestamp orderDate;
private double totalAmount;
private String  status;
private String paymentMethod;

/**
 * 
 */
public Order() {
	super();
}


/**
 * @param orderId
 * @param user_id
 * @param res_id
 * @param orderDate
 * @param totalAmount
 * @param status
 * @param paymentMethod
 */
public Order(int orderId, int userId, int resId, Timestamp orderDate, double totalAmount, String status,
		String paymentMethod) {
	super();
	this.orderId = orderId;
	this.userId = userId;
	this.resId = resId;
	this.orderDate = orderDate;
	this.totalAmount = totalAmount;
	this.status = status;
	this.paymentMethod = paymentMethod;
}


/**
 * @param userId
 * @param resId
 * @param orderDate
 * @param totalAmount
 * @param status
 * @param paymentMethod
 */
public Order(int userId, int resId, Timestamp orderDate, double totalAmount, String status, String paymentMethod) {
	super();
	this.userId = userId;
	this.resId = resId;
	this.orderDate = orderDate;
	this.totalAmount = totalAmount;
	this.status = status;
	this.paymentMethod = paymentMethod;
}


/**
 * @param status
 */
public Order(String status) {
	super();
	this.status = status;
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
 * @return the userId
 */
public int getUserId() {
	return userId;
}
/**
 * @param userId the userId to set
 */
public void setUserId(int userId) {
	this.userId = userId;
}
/**
 * @return the resId
 */
public int getResId() {
	return resId;
}
/**
 * @param resId the resId to set
 */
public void setResId(int resId) {
	this.resId = resId;
}
/**
 * @return the orderDate
 */
public Timestamp getOrderDate() {
	return orderDate;
}
/**
 * @param orderDate the orderDate to set
 */
public void setOrderDate(Timestamp orderDate) {
	this.orderDate = orderDate;
}
/**
 * @return the totalAmount
 */
public double getTotalAmount() {
	return totalAmount;
}
/**
 * @param totalAmount the totalAmount to set
 */
public void setTotalAmount(double totalAmount) {
	this.totalAmount = totalAmount;
}
/**
 * @return the status
 */
public String getStatus() {
	return status;
}
/**
 * @param status the status to set
 */
public void setStatus(String status) {
	this.status = status;
}
/**
 * @return the paymentMethod
 */
public String getPaymentMethod() {
	return paymentMethod;
}
/**
 * @param paymentMethod the paymentMethod to set
 */
public void setPaymentMethod(String paymentMethod) {
	this.paymentMethod = paymentMethod;
}
@Override
public String toString() {
	return "OrderTable [orderId=" + orderId + ", userId=" + userId + ", resId=" + resId + ", orderDate=" + orderDate
			+ ", totalAmount=" + totalAmount + ", status=" + status + ", paymentMethod=" + paymentMethod + "]";
}



}
