package com.model;

import java.util.HashMap;

public class Cart {
	
	HashMap<Integer,CartItem> item;
	public Cart() {
		item=new HashMap<Integer, CartItem>();
	}

	public HashMap<Integer, CartItem> getItem() {
		return item;
	}

	public void setItem(HashMap<Integer, CartItem> item) {
		this.item = item;
	}
	public int getTotalItem() {
		return item.size();
	}

	public void addItem(CartItem cartItem) {
		int menuId=cartItem.getMenuID();
    		
		if(item.containsKey(menuId)) {
			CartItem existingCartItem=item.get(menuId);
			existingCartItem.setQuantity(existingCartItem.getQuantity()+1);
		}else {
			item.put(menuId, cartItem);
		}
	}

	public void update(int menuId, int quantity) {
		CartItem existingCartItem=item.get(menuId);
		int newQuantity=existingCartItem.getQuantity()+quantity;	
		if(newQuantity<=0) {
			item.remove(menuId);
		}else {
			existingCartItem.setQuantity(newQuantity);		
		}
	}

	public void delete(int menuId) {
		item.remove(menuId);

	}
	
	

}
