package com.dao;

import com.entity.Book_Order;
import com.entity.User;

public interface UserDao 
{
   public boolean UserRegistre(User us);
   
   public User login(String email, String password);
   
   public boolean checkPassword(int id , String ps);
   
   public boolean updateProfile(User us);
   
   public boolean checkUser(String em);
   
   
}
