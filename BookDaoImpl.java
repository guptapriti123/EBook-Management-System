package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.Book_details;

public class BookDaoImpl implements BookDao
{
    
	private Connection conn;
	
	
	public BookDaoImpl(Connection conn) {
		super();
		this.conn = conn;
	}


	@Override
	public boolean addBooks(Book_details b) 
	{
	    boolean f = false;
	    try
	    {
	    	String sql = "insert into book_details(bookname,author,price,bookCategory,status,photoname,email) values(?,?,?,?,?,?,?)";
	    	PreparedStatement ps = conn.prepareStatement(sql);
	    	ps.setString(1, b.getBookName());
	    	ps.setString(2, b.getAuthor());
	    	ps.setString(3, b.getPrice());
	    	ps.setString(4, b.getBookCategory());
	    	ps.setString(5, b.getStatus());
	    	ps.setString(6, b.getPhotoName());
	    	ps.setString(7, b.getEmail());
	    	int i=ps.executeUpdate();
	    	if(i==1)
	    	{
	    		f=true;
	    	}
	    }
	    catch(Exception e)
	    {
	    	e.printStackTrace();
	    }
		
		return f;
	}


	@Override
	public List<Book_details> getAllBooks() 
	{
		List<Book_details> list= new ArrayList<Book_details>();
		Book_details b = null;
		try
		{
			String sql="SELECT * FROM book_details";
			PreparedStatement ps = conn.prepareStatement(sql);
			
			ResultSet rs = ps.executeQuery();
			while(rs.next())
			{
				b= new Book_details();
				b.setBookId(rs.getInt(1));
				b.setBookName(rs.getString(2));
				b.setAuthor(rs.getString(3));
				b.setPrice(rs.getString(4));
				b.setBookCategory(rs.getString(5));
				b.setStatus(rs.getString(6));
				b.setPhotoName(rs.getString(7));
				b.setEmail(rs.getString(8));
				list.add(b);
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return list;
	}


	@Override
	public Book_details getBookById(int id) 
	{
	    Book_details b = null;
		try
		{
			String sql = "select * from book_details where bookId=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();
			while(rs.next())
			{
				b= new Book_details();
				b.setBookId(rs.getInt(1));
				b.setBookName(rs.getString(2));
				b.setAuthor(rs.getString(3));
				b.setPrice(rs.getString(4));
				b.setBookCategory(rs.getString(5));
				b.setStatus(rs.getString(6));
				b.setPhotoName(rs.getString(7));
				b.setEmail(rs.getString(8));
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		return b;
	}


	@Override
	public boolean updateEditBooks(Book_details b) 
	{
	    boolean f = false;	
	    try
	    {
	    	String sql = "update book_details set bookname=?,author=?,price=?,bookCategory=?, status=? where bookId=?";
	    	PreparedStatement ps = conn.prepareStatement(sql);
	    	ps.setString(1, b.getBookName());
	    	ps.setString(2, b.getAuthor());
	    	ps.setString(3, b.getPrice());
	    	ps.setString(4, b.getBookCategory());
	    	ps.setString(5,b.getStatus());
	    	ps.setInt(6, b.getBookId());
	    	
	    	int i = ps.executeUpdate();
	    	if(i==1)
	    	{
	    		f=true;
	    	}
	    }
	    catch(Exception e)
	    {
	    	e.printStackTrace();
	    }
	    
		return f;
	}


	@Override
	public boolean deleteBooks(int id) 
	{
		boolean f = false;
		try
		{
			String sql = "delete from book_details where bookId=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, id);
			int i = ps.executeUpdate();
			if(i==1)
			{
				f=true;
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		return f;
	}


	@Override
	public List<Book_details> getNewBook() 
	{
	    List<Book_details> list = new ArrayList<Book_details>();
	    Book_details b = null;
	    try {
	        String sql = "SELECT * FROM book_details WHERE bookCategory=? AND status=? order by bookId DESC";
	        PreparedStatement ps = conn.prepareStatement(sql);
	        ps.setString(1, "New");      // Category
	        ps.setString(2, "Active");   // Status
	        ResultSet rs = ps.executeQuery();
	        int i = 1;
	        while (rs.next() && i <= 4) {
	            b = new Book_details();
	            b.setBookId(rs.getInt(1));
	            b.setBookName(rs.getString(2));
	            b.setAuthor(rs.getString(3));
	            b.setPrice(rs.getString(4));
	            b.setBookCategory(rs.getString(5));
	            b.setStatus(rs.getString(6));
	            b.setPhotoName(rs.getString(7));
	            b.setEmail(rs.getString(8));
	            list.add(b);
	            i++;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}


	@Override
	public List<Book_details> getRecentBook() 
	{
		List<Book_details> list = new ArrayList<Book_details>();
	    Book_details b = null;
	    try {
	        String sql = "SELECT * FROM book_details WHERE status=? order by bookId DESC";
	        PreparedStatement ps = conn.prepareStatement(sql);
	        ps.setString(1, "Active");   // Status
	        ResultSet rs = ps.executeQuery();
	        int i = 1;
	        while (rs.next() && i <= 4) {
	            b = new Book_details();
	            b.setBookId(rs.getInt(1));
	            b.setBookName(rs.getString(2));
	            b.setAuthor(rs.getString(3));
	            b.setPrice(rs.getString(4));
	            b.setBookCategory(rs.getString(5));
	            b.setStatus(rs.getString(6));
	            b.setPhotoName(rs.getString(7));
	            b.setEmail(rs.getString(8));
	            list.add(b);
	            i++;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}


	@Override
	public List<Book_details> getOldBook() 
	{
		List<Book_details> list = new ArrayList<Book_details>();
	    Book_details b = null;
	    try {
	        String sql = "SELECT * FROM book_details WHERE bookCategory=? AND status=? order by bookId DESC";
	        PreparedStatement ps = conn.prepareStatement(sql);
	        ps.setString(1, "Old");      // Category
	        ps.setString(2, "Active");   // Status
	        ResultSet rs = ps.executeQuery();
	        int i = 1;
	        while (rs.next() && i <= 4) {
	            b = new Book_details();
	            b.setBookId(rs.getInt(1));
	            b.setBookName(rs.getString(2));
	            b.setAuthor(rs.getString(3));
	            b.setPrice(rs.getString(4));
	            b.setBookCategory(rs.getString(5));
	            b.setStatus(rs.getString(6));
	            b.setPhotoName(rs.getString(7));
	            b.setEmail(rs.getString(8));
	            list.add(b);
	            i++;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}


	@Override
	public List<Book_details> getAllRecentBook() 
	{
		List<Book_details> list = new ArrayList<Book_details>();
	    Book_details b = null;
	    try 
	    {
	        String sql = "SELECT * FROM book_details WHERE status=? order by bookId DESC";
	        PreparedStatement ps = conn.prepareStatement(sql);
	        ps.setString(1, "Active");   // Status
	        ResultSet rs = ps.executeQuery();
	        while (rs.next())
	        {
	            b = new Book_details();
	            b.setBookId(rs.getInt(1));
	            b.setBookName(rs.getString(2));
	            b.setAuthor(rs.getString(3));
	            b.setPrice(rs.getString(4));
	            b.setBookCategory(rs.getString(5));
	            b.setStatus(rs.getString(6));
	            b.setPhotoName(rs.getString(7));
	            b.setEmail(rs.getString(8));
	            list.add(b);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}


	@Override
	public List<Book_details> getAllNewBook() 
	{
		List<Book_details> list = new ArrayList<Book_details>();
	    Book_details b = null;
	    try {
	        String sql = "SELECT * FROM book_details WHERE bookCategory=? AND status=? order by bookId DESC";
	        PreparedStatement ps = conn.prepareStatement(sql);
	        ps.setString(1, "New");      // Category
	        ps.setString(2, "Active");   // Status
	        ResultSet rs = ps.executeQuery();
	        while (rs.next()) 
	        {
	            b = new Book_details();
	            b.setBookId(rs.getInt(1));
	            b.setBookName(rs.getString(2));
	            b.setAuthor(rs.getString(3));
	            b.setPrice(rs.getString(4));
	            b.setBookCategory(rs.getString(5));
	            b.setStatus(rs.getString(6));
	            b.setPhotoName(rs.getString(7));
	            b.setEmail(rs.getString(8));
	            list.add(b);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}


	@Override
	public List<Book_details> getAllOldBook() 
	{
		List<Book_details> list = new ArrayList<Book_details>();
	    Book_details b = null;
	    try {
	        String sql = "SELECT * FROM book_details WHERE bookCategory=? AND status=? order by bookId DESC";
	        PreparedStatement ps = conn.prepareStatement(sql);
	        ps.setString(1, "Old");      // Category
	        ps.setString(2, "Active");   // Status
	        ResultSet rs = ps.executeQuery();
	        while (rs.next()) 
	        {
	            b = new Book_details();
	            b.setBookId(rs.getInt(1));
	            b.setBookName(rs.getString(2));
	            b.setAuthor(rs.getString(3));
	            b.setPrice(rs.getString(4));
	            b.setBookCategory(rs.getString(5));
	            b.setStatus(rs.getString(6));
	            b.setPhotoName(rs.getString(7));
	            b.setEmail(rs.getString(8));
	            list.add(b);
	        }
	    } catch (Exception e) 
	    {
	        e.printStackTrace();
	    }
	    return list;
	}


	@Override
	public List<Book_details> getBookBySearch(String ch) 
	{
		List<Book_details> list = new ArrayList<Book_details>();
		Book_details b = null;
		try
		{
			String sql = "select * from book_details where bookname like ? or author like ? or bookCategory like ? and status =?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, "%"+ch+"%");
			ps.setString(2, "%"+ch+"%");
			ps.setString(3, "%"+ch+"%");
			ps.setString(4, "Active");
			
			ResultSet rs = ps.executeQuery();
	        while (rs.next()) 
	        {
	            b = new Book_details();
	            b.setBookId(rs.getInt(1));
	            b.setBookName(rs.getString(2));
	            b.setAuthor(rs.getString(3));
	            b.setPrice(rs.getString(4));
	            b.setBookCategory(rs.getString(5));
	            b.setStatus(rs.getString(6));
	            b.setPhotoName(rs.getString(7));
	            b.setEmail(rs.getString(8));
	            list.add(b);
	        }
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return list;
	}

	
	
   
}
