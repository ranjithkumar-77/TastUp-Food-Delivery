
package com.dao.imp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.model.Menu;
import com.dao.inter.MenuDAO;
import com.utility.DBConnection;

public class MenuDAOImp implements MenuDAO {

    @Override
    public void addMenu(Menu menu) {

        String QUERY = "INSERT INTO menu "
                + "(RestaurantID, ItemName, Description, Price, IsAvailable, ImagePath) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setInt(1, menu.getRestaurantID());
            pst.setString(2, menu.getItemName());
            pst.setString(3, menu.getDescription());
            pst.setDouble(4, menu.getPrice());
            pst.setBoolean(5, menu.isIsAvailable());
            pst.setString(6, menu.getImagePath());

            pst.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Menu getMenu(int MenuID) {

        String QUERY = "SELECT * FROM menu WHERE menuID=?";
        Menu menu = null;

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setInt(1, MenuID);

            try (ResultSet res = pst.executeQuery()) {
                if (res.next()) {
                    menu = getResultSet(res);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return menu;
    }

    // Used during checkout to validate menu item and retrieve DB price
    public Menu getAvailableMenuItem(
            int menuID, int restaurantID, Connection connection)
            throws SQLException {

        String QUERY = "SELECT m.* FROM menu m "
                + "INNER JOIN restaurant r "
                + "ON m.RestaurantID = r.RestaurantID "
                + "WHERE m.MenuID = ? "
                + "AND m.RestaurantID = ? "
                + "AND m.IsActive = TRUE "
                + "AND m.IsAvailable = TRUE "
                + "AND r.IsActive = TRUE";

        try (PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setInt(1, menuID);
            pst.setInt(2, restaurantID);

            try (ResultSet res = pst.executeQuery()) {
                if (res.next()) {
                    return getResultSet(res);
                }
            }
        }

        return null;
    }

    @Override
    public void updateMenu(Menu menu) {

        String QUERY = "UPDATE menu SET itemname=?, "
                + "description=?, price=?, isavailable=? "
                + "WHERE menuid=?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setString(1, menu.getItemName());
            pst.setString(2, menu.getDescription());
            pst.setDouble(3, menu.getPrice());
            pst.setBoolean(4, menu.isIsAvailable());
            pst.setInt(5, menu.getMenuID());

            pst.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteMenu(int menuID) {

        String QUERY = "UPDATE menu SET IsActive = FALSE WHERE MenuID = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setInt(1, menuID);

            int rows = pst.executeUpdate();

            if (rows > 0) {
                System.out.println("Menu item deactivated successfully!");
            } else {
                System.out.println("Menu item not found!");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Menu> getAllMenu(int restaurantID) {

        String QUERY = "SELECT * FROM menu "
                + "WHERE RestaurantID=? "
                + "AND IsActive = TRUE "
                + "AND IsAvailable = TRUE";

        List<Menu> list = new ArrayList<>();

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY)) {

            pst.setInt(1, restaurantID);

            try (ResultSet res = pst.executeQuery()) {
                while (res.next()) {
                    list.add(getResultSet(res));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public List<Menu> getAllMenusForAdmin() {

        String QUERY = "SELECT m.* FROM menu m "
                + "INNER JOIN restaurant r "
                + "ON m.RestaurantID = r.RestaurantID "
                + "WHERE r.IsActive = TRUE AND m.IsActive = TRUE";

        List<Menu> list = new ArrayList<>();

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement pst = connection.prepareStatement(QUERY);
             ResultSet res = pst.executeQuery()) {

            while (res.next()) {
                list.add(getResultSet(res));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    public static Menu getResultSet(ResultSet res)
            throws SQLException {

        int menuID = res.getInt("MenuID");
        int RestaurantID = res.getInt("RestaurantID");
        String ItemName = res.getString("ItemName");
        String Description = res.getString("Description");
        double Price = res.getDouble("Price");
        boolean IsAvailable = res.getBoolean("IsAvailable");
        String ImagePath = res.getString("ImagePath");

        return new Menu(
                menuID,
                RestaurantID,
                ItemName,
                Description,
                Price,
                IsAvailable,
                ImagePath
        );
    }
}
