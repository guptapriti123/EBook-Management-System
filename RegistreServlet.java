package com.user.servlet;

import java.io.IOException;

import com.DB.DBConnection;
import com.dao.UserDaoImpl;
import com.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/register")
public class RegistreServlet extends HttpServlet
{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	  
		try
		{
			String name = req.getParameter("fname");
			String email = req.getParameter("email");
			String phno = req.getParameter("phno");
			String password = req.getParameter("password");
			String check = req.getParameter("check");
			
			//System.out.println(name +" "+ email +" "+ phno +" "+ password +" "+ check);
			
			User us = new User();
			us.setName(name);
			us.setEmail(email);
			us.setPhone(phno);
			us.setPassword(password);
			
			HttpSession sess= req.getSession();
			if(check!=null) 
			{
			  UserDaoImpl dao = new UserDaoImpl(DBConnection.getConn());
			  boolean f2 = dao.checkUser(email);
			  if(f2)
			  {
				  boolean f = dao.UserRegistre(us);
				  
				  if(f)
				  {
					 
					  sess.setAttribute("succMsg", "Registeration Successfully...");
					  resp.sendRedirect("register.jsp");
				  }
				  else
				  {
					 //System.out.println("Something went wrong...");
					  sess.setAttribute("failedMsg", "Something went wrong...");
					  resp.sendRedirect("register.jsp");
				  } 
			  }
			  else
			  {
				  sess.setAttribute("failedMsg", "User Already Exist...Try another EmailId");
				  resp.sendRedirect("register.jsp");
			  }
			}
			else
			{
				//System.out.println("Please Check Agree & Terms Condition");
				sess.setAttribute("failedMsg", "Please Check Agree & Terms Condition...");
				  resp.sendRedirect("register.jsp");
			}
			
		}
		catch(Exception ex)
		{
			ex.printStackTrace();
		}
	}
	
}
