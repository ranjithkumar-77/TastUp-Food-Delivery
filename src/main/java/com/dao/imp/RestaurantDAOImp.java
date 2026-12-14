
package com.dao.imp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.dao.inter.RestaurantDAO;
import com.model.Restaurant;
import com.utility.DBConnection;

public class RestaurantDAOImp implements RestaurantDAO {

	public static Connection con = DBConnection.getConnection();

	@Override
	public void addRestaurant(Restaurant rest) {

		String QUERY = "INSERT INTO restaurant "
				+ "(Name, CuisineType, DeliveryTime, Address, Rating, IsActive, ImagePath) "
				+ "VALUES (?, ?, ?, ?, ?, ?, ?)";

		try {
			PreparedStatement pst = con.prepareStatement(QUERY);

			pst.setString(1, rest.getName());
			pst.setString(2, rest.getCuisineType());
			pst.setInt(3, rest.getDeliveryTime());
			pst.setString(4, rest.getAddress());
			pst.setDouble(5, rest.getRating());
			pst.setBoolean(6, rest.isIsActive());
			pst.setString(7, rest.getImagePath());

			pst.executeUpdate();

			System.out.println("Restaurant added successfully!");

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public Restaurant getRestaurant(int RestaurantID) {

		String QUERY = "SELECT * FROM restaurant WHERE RestaurantID = ?";
		Restaurant rest = null;

		try {
			PreparedStatement pst = con.prepareStatement(QUERY);
			pst.setInt(1, RestaurantID);

			ResultSet res = pst.executeQuery();

			if (res.next()) {
				rest = getResultSet(res);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return rest;
	}

	@Override
	public void updateRestaurant(Restaurant rest) {

		String QUERY = "UPDATE restaurant SET Name=?, CuisineType=?, "
				+ "DeliveryTime=?, Address=?, Rating=?, IsActive=?, ImagePath=? "
				+ "WHERE RestaurantID=?";

		try {
			PreparedStatement pst = con.prepareStatement(QUERY);

			pst.setString(1, rest.getName());
			pst.setString(2, rest.getCuisineType());
			pst.setInt(3, rest.getDeliveryTime());
			pst.setString(4, rest.getAddress());
			pst.setDouble(5, rest.getRating());
			pst.setBoolean(6, rest.isIsActive());
			pst.setString(7, rest.getImagePath());
			pst.setInt(8, rest.getRestaurantID());

			pst.executeUpdate();

			System.out.println("Restaurant updated successfully!");

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}


	@Override
	public void deleteRestaurant(int RestaurantID) {

		String QUERY = "UPDATE restaurant SET IsActive = FALSE WHERE RestaurantID = ?";

		try {
			PreparedStatement pst = con.prepareStatement(QUERY);

			pst.setInt(1, RestaurantID);

			int rows = pst.executeUpdate();

			if (rows > 0) {
				System.out.println("Restaurant deactivated successfully!");
			} else {
				System.out.println("Restaurant not found!");
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public List<Restaurant> getAllRestaurant() {

		String QUERY = "SELECT * FROM restaurant WHERE IsActive = TRUE";

		List<Restaurant> list = new ArrayList<>();

		try {
			Statement smt = con.createStatement();
			ResultSet res = smt.executeQuery(QUERY);

			while (res.next()) {

				Restaurant rest = getResultSet(res);
				list.add(rest);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public List<Restaurant> getAllRestaurantsForAdmin() {

		String QUERY = "SELECT * FROM restaurant WHERE IsActive = TRUE";

		List<Restaurant> list = new ArrayList<>();

		try {
			Statement smt = con.createStatement();
			ResultSet res = smt.executeQuery(QUERY);

			while (res.next()) {
				Restaurant rest = getResultSet(res);
				list.add(rest);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return list;
	}

	public static Restaurant getResultSet(ResultSet res) throws SQLException {

		int restaurantID = res.getInt("RestaurantID");
		String name = res.getString("Name");
		String cuisineType = res.getString("CuisineType");
		int deliveryTime = res.getInt("DeliveryTime");
		String address = res.getString("Address");
		double rating = res.getDouble("Rating");
		boolean isActive = res.getBoolean("IsActive");
		String imagepath = res.getString("ImagePath");

		Restaurant rest = new Restaurant(
				restaurantID,
				name,
				cuisineType,
				deliveryTime,
				address,
				rating,
				isActive,
				imagepath
				);

		return rest;
	}
}
