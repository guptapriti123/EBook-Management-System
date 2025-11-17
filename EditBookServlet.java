package com.admin.servlet;

import java.io.IOException;

import com.DB.DBConnection;
import com.dao.BookDaoImpl;
import com.entity.Book_details;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/editbooks")
public class EditBookServlet extends HttpServlet
{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		try
		{
			int id = Integer.parseInt(req.getParameter("id"));
			String bookName = req.getParameter("bname");
	   		String author = req.getParameter("author");
	   		String price = req.getParameter("price");
	   		String category=req.getParameter("category");
	   		String status = req.getParameter("status");
	   		
	   		Book_details b = new Book_details();
	   		b.setBookId(id);
	   		b.setBookName(bookName);
	   		b.setAuthor(author);
	   		b.setPrice(price);
	   		b.setBookCategory(category);
	   		b.setStatus(status);
	   		
	   		BookDaoImpl dao = new BookDaoImpl(DBConnection.getConn());
	   		boolean f = dao.updateEditBooks(b);
	   		
	   		HttpSession session= req.getSession();
	   		
	   		if(f)
	   		{
	   			session.setAttribute("succMsg", "Book Update Successfully..");
	   			resp.sendRedirect("admin/all_books.jsp");
	   		}
	   		else
	   		{
	   			session.setAttribute("failedMsg", "Something wrong on server..");
	   			resp.sendRedirect("admin/all_books.jsp");
	   		}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
	}
   
}
