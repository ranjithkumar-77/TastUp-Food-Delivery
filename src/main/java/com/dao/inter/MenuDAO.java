
package com.dao.inter;

import java.util.List;
import com.model.Menu;

public interface MenuDAO {

    void addMenu(Menu menu);

    Menu getMenu(int MenuID);

    void updateMenu(Menu menu);

    void deleteMenu(int menuID);

    List<Menu> getAllMenu(int restaurantID);

    // Admin: Get menu items from all restaurants
    List<Menu> getAllMenusForAdmin();
}
