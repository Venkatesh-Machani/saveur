package com.food.model;

import java.util.List;

public class CartItem {
private int menuId;
private int restaurantId;
private String itemName;
private double price;
private int quantity;
private String image;
/**
 * 
 */
public CartItem() {
	super();
}

/**
 * @param menuId
 * @param restaurantId
 * @param itemName
 * @param price
 * @param quantity
 */
public CartItem(int menuId, int restaurantId, String itemName, double price, int quantity, String image) {
	super();
	this.menuId = menuId;
	this.restaurantId = restaurantId;
	this.itemName = itemName;
	this.price = price;
	this.quantity = quantity;
	this.image = image;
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
 * @return the itemName
 */
public String getItemName() {
	return itemName;
}

/**
 * @param itemName the itemName to set
 */
public void setItemName(String itemName) {
	this.itemName = itemName;
}

/**
 * @return the restaurantId
 */
public int getRestaurantId() {
	return restaurantId;
}
/**
 * @param restaurantId the restaurantId to set
 */
public void setRestaurantId(int restaurantId) {
	this.restaurantId = restaurantId;
}
/**
 * @return the price
 */
public double getPrice() {
	return price;
}
/**
 * @param price the price to set
 */
public void setPrice(double price) {
	this.price = price;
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
 * @return the image
 */
public String getImage() {
	return image;
}

/**
 * @param image the image to set
 */
public void setImage(String image) {
	this.image = image;
}

@Override
public String toString() {
	return "CartItem [menuId=" + menuId + ", restaurantId=" + restaurantId + ", itemName=" + itemName + ", price="
			+ price + ", quantity=" + quantity + ", image=" + image + "]";
}



}
