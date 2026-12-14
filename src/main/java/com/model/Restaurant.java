package com.model;

public class Restaurant {

	private int RestaurantID;

	private String Name;

	private String CuisineType;

	private int DeliveryTime;

	private String Address;

	private double Rating;

	private boolean IsActive;

	private String Imagepath;

	public Restaurant(int restaurantID, String name, String cuisineType, int deliveryTime, String address,

			double rating, boolean isActive, String imagepath) {

		super();

		RestaurantID = restaurantID;

		Name = name;

		CuisineType = cuisineType;

		DeliveryTime = deliveryTime;

		Address = address;

		Rating = rating;

		IsActive = isActive;

		Imagepath = imagepath;

	}

	public Restaurant(String name, String cuisineType, int deliveryTime, String address, double rating,

			boolean isActive) {

		super();

		Name = name;

		CuisineType = cuisineType;

		DeliveryTime = deliveryTime;

		Address = address;

		Rating = rating;

		IsActive = isActive;

	}

	public int getRestaurantID() {

		return RestaurantID;

	}

	public void setRestaurantID(int restaurantID) {

		RestaurantID = restaurantID;

	}

	public String getName() {

		return Name;

	}

	public void setName(String name) {

		Name = name;

	}

	public String getCuisineType() {

		return CuisineType;

	}

	public void setCuisineType(String cuisineType) {

		CuisineType = cuisineType;

	}

	public int getDeliveryTime() {

		return DeliveryTime;

	}

	public void setDeliveryTime(int deliveryTime) {

		DeliveryTime = deliveryTime;

	}

	public String getAddress() {

		return Address;

	}

	public void setAddress(String address) {

		Address = address;

	}

	public double getRating() {

		return Rating;

	}

	public void setRating(double rating) {

		Rating = rating;

	}

	public boolean isIsActive() {

		return IsActive;

	}

	public void setIsActive(boolean isActive) {

		IsActive = isActive;

	}

	public String getImagePath() {
	    return Imagepath;
	}

	public void setImagePath(String imagepath) {
	    Imagepath = imagepath;
	}

	@Override

	public String toString() {

		return "Restaurant [RestaurantID=" + RestaurantID + ", Name=" + Name + ", CuisineType=" + CuisineType

				+ ", DeliveryTime=" + DeliveryTime + ", Address=" + Address + ", Rating=" + Rating + ", IsActive="

				+ IsActive + ", Imagepath=" + Imagepath + "]";

	}




}
