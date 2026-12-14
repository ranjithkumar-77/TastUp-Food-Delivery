package com.model;

import java.sql.Timestamp;

public class OrderTable {

private int orderid;

private int id;

private int restaurantid;

private Timestamp orderdate;

private double totalamount;

private String status;

private String paymentmethod;

public OrderTable() {

}


public OrderTable(int orderid, int id, int restaurantid, Timestamp orderdate, double totalamount, String status,

		String paymentmethod) {

	super();

	this.orderid = orderid;

	this.id = id;

	this.restaurantid = restaurantid;

	this.orderdate = orderdate;

	this.totalamount = totalamount;

	this.status = status;

	this.paymentmethod = paymentmethod;

}


public OrderTable(int id, int restaurantid, double totalamount, String status, String paymentmethod) {
	super();
	this.id = id;
	this.restaurantid = restaurantid;
	this.totalamount = totalamount;
	this.status = status;
	this.paymentmethod = paymentmethod;
}


public OrderTable(Timestamp orderdate, double totalamount, String status, String paymentmethod) {

	super();

	this.orderdate = orderdate;

	this.totalamount = totalamount;

	this.status = status;

	this.paymentmethod = paymentmethod;

}


public OrderTable(double totalamount, String status, String paymentmethod) {

	super();

	this.totalamount = totalamount;

	this.status = status;

	this.paymentmethod = paymentmethod;

}

public int getId() {

	return id;

}

public void setId(int id) {

	this.id = id;

}

public int getOrderid() {

	return orderid;

}

public void setOrderid(int orderid) {

	this.orderid = orderid;

}

public Timestamp getOrderdate() {

	return orderdate;

}

public void setOrderdate(Timestamp orderdate) {

	this.orderdate = orderdate;

}

public double getTotalamount() {

	return totalamount;

}

public void setTotalamount(double totalamount) {

	this.totalamount = totalamount;

}

public String getStatus() {

	return status;

}

public void setStatus(String status) {

	this.status = status;

}

public String getPaymentmethod() {

	return paymentmethod;

}

public void setPaymentmethod(String paymentmethod) {

	this.paymentmethod = paymentmethod;

}

public int getRestaurantid() {

	return restaurantid;

}

public void setRestaurantid(int restaurantid) {

	this.restaurantid = restaurantid;

}

@Override

public String toString() {

	return "OrderTable [id=" + id + ", orderid=" + orderid + ", orderdate=" + orderdate + ", totalamount=" + totalamount

			+ ", status=" + status + ", paymentmethod=" + paymentmethod + ", restaurantid=" + restaurantid + "]";

}
}