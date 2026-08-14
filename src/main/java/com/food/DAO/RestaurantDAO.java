package com.food.DAO;

import java.util.List;

import com.food.model.Restaurant;

public interface RestaurantDAO {
	void addRestaurant(Restaurant res);
	Restaurant getRestaurant(int id);
	List<Restaurant> getAllRestaurant();
	void updateRestaurant(Restaurant res);
	void deleteRestaurant(int id);
}
