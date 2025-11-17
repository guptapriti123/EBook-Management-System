package com.user.servlet;

import java.io.IOException;

import com.DB.DBConnection;
import com.dao.BookDaoImpl;
import com.dao.CartDaoImpl;
import com.entity.Book_details;
import com.entity.Cart;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/cart")
public class CartServlet extends HttpServlet
{

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		try
		{
			int bid = Integer.parseInt(req.getParameter("bid"));
		    int uid = Integer.parseInt(req.getParameter("uid"));

		    BookDaoImpl dao = new BookDaoImpl(DBConnection.getConn());
		    Book_details b = dao.getBookById(bid);

		    Cart c = new Cart();
		    c.setBid(bid);
		    c.setUid(uid);
		    c.setBookname(b.getBookName());
		    c.setAuthor(b.getAuthor());
		    c.setPrice(Double.parseDouble(b.getPrice()));
		    c.setTotal_price(Double.parseDouble(b.getPrice()));

		    CartDaoImpl dao2 = new CartDaoImpl(DBConnection.getConn());
		    boolean f = dao2.addCart(c);
		    
		    HttpSession session = req.getSession();
		    if (f)
		    {
		    	session.setAttribute("addCart","Book Added to Cart Success");
		        resp.sendRedirect("all_new_book.jsp");
		    } 
		    else
		    {
		    	session.setAttribute("failed","something wrong on server");
		        resp.sendRedirect("all_new_book.jsp");
		    } 
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
	}
   
}
