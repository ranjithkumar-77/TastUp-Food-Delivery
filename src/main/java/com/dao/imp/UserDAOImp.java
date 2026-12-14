package com.dao.imp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.dao.inter.UserDAO;
import com.model.User;
import com.utility.DBConnection;

public class UserDAOImp implements UserDAO {
	public static Connection con=DBConnection.getConnection();
	
	@Override
	public int addUser(User user) {
		String QUERY="insert into userdet(name,email,password,phone,address,role,createddate,lastlogindate) values(?,?,?,?,?,?,?,?)";

	 try {
		PreparedStatement pst= con.prepareStatement(QUERY);
		pst.setString(1,user.getName());
		pst.setString(2,user.getEmail());
		pst.setString(3,user.getPassword());
		pst.setString(4,user.getPhone());
		pst.setString(5,user.getAddress());
		pst.setString(6,user.getRole());
		pst.setTimestamp(7,new Timestamp(System.currentTimeMillis()));
		pst.setTimestamp(8,new Timestamp(System.currentTimeMillis()));
		
		return pst.executeUpdate();		
		
	} catch (SQLException e) {
		e.printStackTrace();
	}
	 return 0;
		
	}

	@Override
	public User getUser(int id) {
		String QUERY="select * from userdet where id=?";
		User user=null;
		try {
			PreparedStatement pst=con.prepareStatement(QUERY);
			pst.setInt(1,id);
			ResultSet res=pst.executeQuery();
			while(res.next()) {
			user=getResultSet(res);
			}
		
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return user;
         		
	}

	@Override
	public void updateUser(User user) {

	    String QUERY = "UPDATE userdet SET name=?, email=?, phone=?, lastlogindate=? WHERE id=?";

	    try {
	        PreparedStatement pst = con.prepareStatement(QUERY);

	        pst.setString(1, user.getName());
	        pst.setString(2, user.getEmail());
	        pst.setString(3, user.getPhone());
	        pst.setTimestamp(4, new Timestamp(System.currentTimeMillis()));
	        pst.setInt(5, user.getId());

	        pst.executeUpdate();

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}
	@Override
	public void deleteUser(int id) {
    String QUERY="delete from userdet where id=?";
    try {
		PreparedStatement pst=con.prepareStatement(QUERY);
		pst.setInt(1, id);
		pst.executeUpdate();
	} catch (SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	}

	@Override
	public List<User> getAllUser() {
     String QEURY="select * from userdet";
     List<User>users=new ArrayList<User>();
     try {
		Statement smt=con.createStatement();
		ResultSet res=smt.executeQuery(QEURY);
		while(res.next()) {
			User user=getResultSet(res);
			users.add(user);
			
		}
		
	} catch (SQLException e) {
		e.printStackTrace();
	}
		return users;
	}
	
	
	@Override
	public User getUserByEmail(String email) {

	    String QUERY = "SELECT * FROM userdet WHERE email = ?";

	    try {
	        PreparedStatement ps = con.prepareStatement(QUERY);
	        ps.setString(1, email);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            User user = new User(
	                rs.getInt("id"),
	                rs.getString("name"),
	                rs.getString("email"),
	                rs.getString("password"),
	                rs.getString("phone"),
	                rs.getString("address"),
	                rs.getString("role"),
	                rs.getTimestamp("createddate"),
	                rs.getTimestamp("lastlogindate")
	            );

	            return user;
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return null;
	}
	
	public static User getResultSet(ResultSet res) throws SQLException {
    	User user=null;
			int id=res.getInt("id");
			String name=res.getString("name");
			String email=res.getString("email");
			String password=res.getString("password");
			String phone=res.getString("phone");
			String address=res.getString("address");
			String role=res.getString("role");
			Timestamp createddate=res.getTimestamp("createddate");
			Timestamp lastlogindate=res.getTimestamp("lastlogindate");
			user=new User(id,name,email,password,phone,address,role,createddate,lastlogindate);
		return user;
	}
	
	public boolean updatePassword(int userId, String password) {

	    String QUERY = "UPDATE userdet SET password=? WHERE id=?";

	    try {
	        PreparedStatement pst = con.prepareStatement(QUERY);

	        pst.setString(1, password);
	        pst.setInt(2, userId);

	        int rows = pst.executeUpdate();

	        return rows > 0;

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return false;
	}

	public boolean updateAddress(int userId, String address) {

	    String QUERY = "UPDATE userdet SET address=? WHERE id=?";

	    try {
	        PreparedStatement pst = con.prepareStatement(QUERY);

	        pst.setString(1, address);
	        pst.setInt(2, userId);

	        int rows = pst.executeUpdate();

	        return rows > 0;

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return false;
	}
	
	public List<User> getAllCustomers() {

	    String QUERY = "SELECT * FROM userdet WHERE role = 'Customer' ORDER BY id DESC";

	    List<User> customers = new ArrayList<>();

	    try {
	        Statement smt = con.createStatement();
	        ResultSet res = smt.executeQuery(QUERY);

	        while (res.next()) {
	            User user = getResultSet(res);
	            customers.add(user);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return customers;
	}

}
