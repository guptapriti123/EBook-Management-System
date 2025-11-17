<%@page import="com.entity.User"%>
<%@page import="com.entity.Book_details"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnection"%>
<%@page import="com.dao.BookDaoImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EBook: Search Book</title>
<%@ include file="all_component/allCSS.jsp" %>
<style type="text/css">
.crd-ho:hover{
  background-color: #cf7f7;
}
</style>
</head>
<body style="background-color:#9e9e9e">
<%
   User u =(User)session.getAttribute("userobj");
%>
<%@include file="all_component/navbar.jsp" %>

  <div class="container-fluid">
    <div class="row p-3">
       <%
        String ch = request.getParameter("ch");
        BookDaoImpl dao2 = new BookDaoImpl(DBConnection.getConn());
        List<Book_details> list2 = dao2.getBookBySearch(ch);
        if(list2 == null || list2.isEmpty())
        { 
        %>
           <h4 class="text-center text-danger">No books found for "<%=ch%>"</h4>
        <%
        } 
        else 
        {
            for(Book_details b : list2)
            {       
        %>                
           <div class="col-md-3">
           <div class="card crd-ho mt-3">
              <div class="card-body text-center">
                 <img alt="" src="all_component/book_img/<%=b.getPhotoName()%>" style="height: 150px ; width: 150px" class="img-thumblin">
                 <b><p><%=b.getBookName() %></b>
                 <br>BY : <%=b.getAuthor() %>
                 <br>Category : <%=b.getBookCategory() %></p>
                 <div class="row">
                  <%
                   if(u == null)
                   {%>
                	   <a href="login.jsp" class="btn btn-danger btn-sm ml-2"><i class="fa-solid fa-cart-plus"></i> Add Cart</a>
                  <% 
                  } else{
                   %>
                      <a href="cart?bid=<%=b.getBookId()%>&&uid=<%=u.getId()%>" class="btn btn-danger btn-sm ml-2"><i class="fa-solid fa-cart-plus"></i> Add Cart</a>
                  <%} %>
                   <a href="view_book.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm ml-1"><i class="fa-solid fa-eye"></i>VIEW</a>
                   <a href="" class="btn btn-primary btn-sm ml-1">&#8377;<%=b.getPrice() %></a>
                 </div>
              </div>
             </div>
           </div>
         <%} 
         } 
        %>

    </div>
  </div>
</body>
</html>