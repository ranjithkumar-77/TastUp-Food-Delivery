package com.servlet;

import java.io.IOException;
import com.model.Menu;

import com.dao.imp.MenuDAOImp;
import com.model.Cart;
import com.model.CartItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/callCartServlet")
public class CartServlet  extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session= req.getSession();
		Cart cart=(Cart)session.getAttribute("cart");
		Integer oldRestaurantID=(Integer)session.getAttribute("restaurantid");

		int restaurantid=Integer.parseInt(req.getParameter("restaurantid"));
		if(cart==null|| oldRestaurantID!=restaurantid) {
			cart=new Cart();
			session.setAttribute("cart", cart);
			session.setAttribute("restaurantId", restaurantid);

		}

		String action=req.getParameter("action");

		if(action.equals("add")) {
			addItemToCart(cart,req);
		}else if(action.equals("update")) {
			updateItemInCart(cart,req);
		}else if(action.equals("delete")) {
			deleteCartItem(cart,req);
		}
		resp.sendRedirect("jsp/cart.jsp");
	}

	private void deleteCartItem(Cart cart, HttpServletRequest req) {
	    int menuId=Integer.parseInt(req.getParameter("menuId"));
		cart.delete(menuId);
	}

	private void updateItemInCart(Cart cart, HttpServletRequest req) {
    int quantity=Integer.parseInt(req.getParameter("quantity"));	
    int menuId=Integer.parseInt(req.getParameter("menuId"));
    cart.update(menuId,quantity);
    
	}

	private void addItemToCart(Cart cart, HttpServletRequest req) {
	    HttpSession session=req.getSession();
		int menuId =Integer.parseInt(req.getParameter("menuId"));
		int quantity =Integer.parseInt(req.getParameter("quantity"));
		MenuDAOImp menuDAOImp= new MenuDAOImp();
		Menu menu=menuDAOImp.getMenu(menuId);
		session.setAttribute("restaurantid", menu.getRestaurantID());
		CartItem cartItem=new CartItem(menuId,menu.getRestaurantID(),menu.getItemName(),menu.getPrice(),quantity,menu.getImagePath());
      cart.addItem(cartItem);
	}
}
