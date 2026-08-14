package com.food.model;

import java.util.Arrays;

public class Restaurant {
	private int restaurantID;
	private String res_name;
	private String cusineType;
	private float rating;
	private int deliveryTime;
	private String address;
	private String imagePath;
	private boolean isActive;
	/**
	 * @param restaurantID
	 * @param res_name
	 * @param cusineType
	 * @param rating
	 * @param deliveryTime
	 * @param address
	 * @param imagePath
	 * @param isActive
	 */
	
	
	public Restaurant(int restaurantID, String res_name, String cusineType, float rating, int deliveryTime,
			String address, String imagePath, boolean isActive) {
		super();
		this.restaurantID = restaurantID;
		this.res_name = res_name;
		this.cusineType = cusineType;
		this.rating = rating;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.imagePath = imagePath;
		this.isActive = isActive;
	}
	/**
	 * @param res_name
	 * @param cusineType
	 * @param rating
	 * @param deliveryTime
	 * @param address
	 * @param imagePath
	 * @param isActive
	 */
	public Restaurant(String res_name, String cusineType, float rating, int deliveryTime, String address,
			String imagePath, boolean isActive) {
		super();
		this.res_name = res_name;
		this.cusineType = cusineType;
		this.rating = rating;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.imagePath = imagePath;
		this.isActive = isActive;
	}
	public Restaurant() {
		// TODO Auto-generated constructor stub
	}
	/**
	 * @return the restaurantID
	 */
	public int getRestaurantID() {
		return restaurantID;
	}
	/**
	 * @param restaurantID the restaurantID to set
	 */
	public void setRestaurantID(int restaurantID) {
		this.restaurantID = restaurantID;
	}
	/**
	 * @return the res_name
	 */
	public String getRes_name() {
		return res_name;
	}
	/**
	 * @param res_name the res_name to set
	 */
	public void setRes_name(String res_name) {
		this.res_name = res_name;
	}
	/**
	 * @return the cusineType
	 */
	public String getCusineType() {
		return cusineType;
	}
	/**
	 * @param cusineType the cusineType to set
	 */
	public void setCusineType(String cusineType) {
		this.cusineType = cusineType;
	}
	/**
	 * @return the rating
	 */
	public float getRating() {
		return rating;
	}
	/**
	 * @param rating the rating to set
	 */
	public void setRating(float rating) {
		this.rating = rating;
	}
	/**
	 * @return the deliveryTime
	 */
	public int getDeliveryTime() {
		return deliveryTime;
	}
	/**
	 * @param deliveryTime the deliveryTime to set
	 */
	public void setDeliveryTime(int deliveryTime) {
		this.deliveryTime = deliveryTime;
	}
	/**
	 * @return the address
	 */
	public String getAddress() {
		return address;
	}
	/**
	 * @param address the address to set
	 */
	public void setAddress(String address) {
		this.address = address;
	}
	/**
	 * @return the imagePath
	 */
	public String  getImagePath() {
		return imagePath;
	}
	/**
	 * @param imagePath the imagePath to set
	 */
	public void setImagePath(String imagePath) {
		this.imagePath = imagePath;
	}
	/**
	 * @return the isActive
	 */
	public boolean isActive() {
		return isActive;
	}
	/**
	 * @param isActive the isActive to set
	 */
	public void setActive(boolean isActive) {
		this.isActive = isActive;
	}
	@Override
	public String toString() {
		return "Restaurant [restaurantID=" + restaurantID + ", res_name=" + res_name + ", cusineType=" + cusineType
				+ ", rating=" + rating + ", deliveryTime=" + deliveryTime + ", address=" + address + ", imagePath="
				+ imagePath + ", isActive=" + isActive + "]";
	}
	
	
}
