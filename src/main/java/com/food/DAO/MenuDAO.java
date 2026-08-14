package com.food.DAO;

import java.util.List;

import com.food.model.Menu;

public interface MenuDAO {
void addMenu(Menu menu);
List<Menu> getMenu(int menuId);
List<Menu> getAllMenu();
void updateMenu(Menu menu);
void deleteMenu(int menuId);
Menu getMenuByMenuId(int menuId);
}
