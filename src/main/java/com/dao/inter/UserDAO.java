package com.dao.inter;

import java.util.List;

import com.model.User;

public interface UserDAO {
	int addUser(User user);
	User getUser(int id);
    void updateUser(User user);
    void deleteUser(int id);
    List<User>getAllUser();
    User getUserByEmail(String email);
}