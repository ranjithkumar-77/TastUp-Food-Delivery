package com.model;

public class OrderItem {

   private int orderid;

   private int orderitemid;

   private int quantity;

   private double itemtotal;

   private int menuid;

   public OrderItem(){

   }

   public OrderItem(int orderid, int orderitemid, int quantity, double itemtotal, int menuid) {

	super();

	this.orderid = orderid;

	this.orderitemid = orderitemid;

	this.quantity = quantity;

	this.itemtotal = itemtotal;

	this.menuid = menuid;

   }

   public OrderItem(int orderid, int quantity, double itemtotal, int menuid) {

	super();

	this.orderid = orderid;

	this.quantity = quantity;

	this.itemtotal = itemtotal;

	this.menuid = menuid;

   }


   public OrderItem(int quantity, double itemtotal, int menuid) {

	super();

	this.quantity = quantity;

	this.itemtotal = itemtotal;

	this.menuid = menuid;

}

   public int getOrderid() {

	return orderid;

   }

   public void setOrderid(int orderid) {

	this.orderid = orderid;

   }

   public int getOrderitemid() {

	return orderitemid;

   }

   public void setOrderitemid(int orderitemid) {

	this.orderitemid = orderitemid;

   }

   public int getQuantity() {

	return quantity;

   }

   public void setQuantity(int quantity) {

	this.quantity = quantity;

   }

   public double getItemtotal() {

	return itemtotal;

   }

   public void setItemtotal(double itemtotal) {

	this.itemtotal = itemtotal;

   }

   public int getMenuid() {

	return menuid;

   }

   public void setMenuid(int menuid) {

	this.menuid = menuid;

   }

   @Override

   public String toString() {

	return "OrderItem [orderid=" + orderid + ", orderitemid=" + orderitemid + ", quantity=" + quantity + ", itemtotal="

			+ itemtotal + ", menuid=" + menuid + "]";

   }
}
