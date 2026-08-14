package com.food.model;

import java.util.HashMap;
import java.util.Map;

public class Cart {
	
	Map<Integer, CartItem >items;
	
	public Cart() {
		items = new HashMap<Integer,CartItem>();
	}

	/**
	 * @return the items
	 */
	public Map<Integer,CartItem> getItems() {
		return items;
	}
	
	public void addItemToCart(CartItem cartItem) {
		int menuId= cartItem.getMenuId();
		if(items.containsKey(menuId)) {
			CartItem existingCartItem = (CartItem) items.get(menuId);
			existingCartItem.setQuantity(existingCartItem.getQuantity());
		}
		else if(!items.containsKey(menuId)){
			items.put(menuId, cartItem);
		}
		
	}

	public void updateItem(int menuId, int quantity) {
		CartItem cartItem = items.get(menuId);
		if(quantity < 1) {
			items.remove(menuId);
		}
		else {
			cartItem.setQuantity(quantity);
			items.put(menuId, cartItem);
		}
	}

	public void removeItemFromCart(int menuId) {
		items.remove(menuId);
	}
	
	
}
