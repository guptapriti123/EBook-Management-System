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

@WebServlet("/update_profile")
public class UpdateProfileServlet extends HttpServlet
{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
	   try
	   {
		   int id = Integer.parseInt(req.getParameter("id"));
		   String name = req.getParameter("fname");
		   String email = req.getParameter("email");
		   String phno = req.getParameter("phno");
		   String password = req.getParameter("password");
		   
		   User us = new User();
		   us.setId(id);
		   us.setName(name);
		   us.setEmail(email);
		   us.setPhone(phno);
		   
		   HttpSession sess = req.getSession();
		   
		   UserDaoImpl dao = new UserDaoImpl(DBConnection.getConn());
		   boolean f = dao.checkPassword(id, password);
		   if(f)
		   {
			   boolean f2 = dao.updateProfile(us);
			   if(f2)
			   {
				   sess.setAttribute("succMsg", "Profile Update Successfully...");
				   resp.sendRedirect("Edit_Profile.jsp");
			   }
			   else
			   {
				   sess.setAttribute("failedMsg", "Something wrong on server..");
				   resp.sendRedirect("Edit_Profile.jsp");
			   }
		   }
		   else
		   {
			   sess.setAttribute("failedMsg", "Your Password is Incorrect");
			   resp.sendRedirect("Edit_Profile.jsp");
		   }
	   }
	   catch(Exception e)
	   {
		   e.printStackTrace();
	   }
	}
   
}
