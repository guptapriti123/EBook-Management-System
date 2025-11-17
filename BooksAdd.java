package com.admin.servlet;

import java.io.File;
import java.io.IOException;

import javax.servlet.http.Part;

import com.DB.DBConnection;
import com.dao.BookDaoImpl;
import com.entity.Book_details;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/add_books")
@MultipartConfig
public class BooksAdd extends HttpServlet
{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
	   	try
	   	{
	   		String bookName = req.getParameter("bname");
	   		String author = req.getParameter("author");
	   		String price = req.getParameter("price");
	   		String category = req.getParameter("category");
	   		String status = req.getParameter("status");
	   	    jakarta.servlet.http.Part part = req.getPart("bimg");
	   		String filename = part.getSubmittedFileName();
	   		
	   		Book_details b= new Book_details(bookName,author,price,category,status,filename,"admin");
	   		
	   		BookDaoImpl dao = new BookDaoImpl(DBConnection.getConn());
	   		
	   		boolean f=dao.addBooks(b);
	   		HttpSession session= req.getSession();
	   		
	   		if(f)
	   		{
	   			String path = getServletContext().getRealPath("")+"all_component/book_img";
		   		File file = new File(path);
		   		part.write(path+ File.separator +filename);
	   			session.setAttribute("succMsg","Book Added Suiccessfully");
	   			resp.sendRedirect("admin/add_books.jsp");
	   		}
	   		else
	   		{
	   			session.setAttribute("failedMsg","something went wrong on server");
	   			resp.sendRedirect("admin/add_books.jsp");
	   		}
	   	}
	   	catch(Exception e)
	   	{
	   		e.printStackTrace();
	   	}
	}
	

}
