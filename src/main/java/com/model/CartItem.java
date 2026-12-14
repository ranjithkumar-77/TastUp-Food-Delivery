package com.model;

public class CartItem {
	
	private int MenuID;
	private int RestaurantID;
	private String ItemName;
	private double Price;
	private int quantity;
	private String ImagePath;
	
	
	public CartItem() {
		
	}
	
	public CartItem(int menuID, int restaurantID, String itemName, double price, int quantity) {
		this(menuID, restaurantID, itemName, price, quantity, null);
	}

	public CartItem(int menuID, int restaurantID, String itemName, double price, int quantity, String imagePath) {
		super();
		MenuID = menuID;
		RestaurantID = restaurantID;
		ItemName = itemName;
		Price = price;
		this.quantity = quantity;
		ImagePath = imagePath;
	}

	public int getItemTotal() {
		return (int)Price*quantity;
	}
	
	public int getMenuID() {
		return MenuID;
	}

	public void setMenuID(int menuID) {
		MenuID = menuID;
	}

	public int getRestaurantID() {
		return RestaurantID;
	}

	public void setRestaurantID(int restaurantID) {
		RestaurantID = restaurantID;
	}

	public String getItemName() {
		return ItemName;
	}

	public void setItemName(String itemName) {
		ItemName = itemName;
	}

	public double getPrice() {
		return Price;
	}

	public void setPrice(double price) {
		Price = price;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public String getImagePath() {
		return ImagePath;
	}

	public void setImagePath(String imagePath) {
		ImagePath = imagePath;
	}

	@Override
	public String toString() {
		return "CartItem [MenuID=" + MenuID + ", RestaurantID=" + RestaurantID + ", ItemName=" + ItemName + ", Price="
				+ Price + ", quantity=" + quantity + ", ImagePath=" + ImagePath + "]";
	}
	
	

}
