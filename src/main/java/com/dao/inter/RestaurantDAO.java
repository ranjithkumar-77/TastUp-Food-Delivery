
package com.dao.inter;

import java.util.List;
import com.model.Restaurant;

public interface RestaurantDAO {

    public void addRestaurant(Restaurant rest);

    public Restaurant getRestaurant(int RestaurantID);

    public void updateRestaurant(Restaurant rest);

    public void deleteRestaurant(int RestaurantID);

    // Used by customer pages (active restaurants only)
    public List<Restaurant> getAllRestaurant();

    // Used by admin page (all restaurants)
    public List<Restaurant> getAllRestaurantsForAdmin();
}
