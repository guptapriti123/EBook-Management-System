package com.user.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

import org.apache.taglibs.standard.tag.common.core.CatchTag;

import com.DB.DBConnection;
import com.dao.BookOrderDaoImpl;
import com.dao.CartDaoImpl;
import com.entity.Book_Order;
import com.entity.Book_details;
import com.entity.Cart;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/order")
public class orderServlet extends HttpServlet
{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		try
		{
			HttpSession session = req.getSession();
			int id = Integer.parseInt(req.getParameter("id"));
			String name = req.getParameter("username");
			String email = req.getParameter("email");
			String phone = req.getParameter("phone");
			String address = req.getParameter("address");
			String landmark = req.getParameter("land");
			String city = req.getParameter("city");
			String state = req.getParameter("state");
			String pincode = req.getParameter("pin");
			String paymentType = req.getParameter("payment");
			
			String fullAdd = address+ "," +landmark+ "," +city+ "," +state+ "," +pincode;
			
			/*System.out.println(name+ " "+email+" "+phone+" "+fullAdd+" "+paymentType);*/
			
			CartDaoImpl dao = new CartDaoImpl(DBConnection.getConn());
			List<Cart> clist = dao.getBookByUser(id);
			
			if(clist.isEmpty())
			{
				session.setAttribute("failedMsg", "Add Item");
				resp.sendRedirect("checkout.jsp");
			}
			else
			{
				BookOrderDaoImpl dao2= new BookOrderDaoImpl(DBConnection.getConn());

				Book_Order o = null;
				
				ArrayList<Book_Order> orderlist = new ArrayList<Book_Order>();
				Random r = new Random();
				for(Cart c : clist)
				{
					o= new Book_Order();
					o.setOrderId("BOOK-ORD-00" + r.nextInt(1000));
					o.setUsername(name);
					o.setEmail(email);
					o.setPhone(phone);
					o.setFullAdd(fullAdd);
					o.setBookName(c.getBookname());
					o.setAuthor(c.getAuthor());
					o.setPrice(c.getPrice()+"");
					o.setPatmentType(paymentType);
					orderlist.add(o);
				}
				
				if("noselect".equals(paymentType))
				{
					session.setAttribute("failedMsg", "Choose Payment Type");
					resp.sendRedirect("checkout.jsp");
				}
				else
				{
					boolean f = dao2.saveOrder(orderlist);
					if(f)
					{
						resp.sendRedirect("order_success.jsp");
					}
					else
					{
						session.setAttribute("failedMsg", "Your Order Failed");
						resp.sendRedirect("checkout.jsp");
					}
				}
			}
		}
		catch (Exception e) 
		{
			e.printStackTrace();
		}
	}
   
}
