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
<title>EBook: All Old Book</title>
<%@ include file="all_component/allCSS.jsp" %>
<style>
.crd-ho:hover{
  transform: scale(1.05);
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
        //int id = Integer.parseInt(request.getParameter("id"));
        BookDaoImpl dao3 = new BookDaoImpl(DBConnection.getConn());
        List<Book_details> list3 = dao3.getAllOldBook();
        for(Book_details b : list3)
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
                      <a href="cart?bid=<%=b.getBookId()%>&&uid=<%=u.getId() %>" class="btn btn-danger btn-sm ml-2"><i class="fa-solid fa-cart-plus"></i> Add Cart</a>
                  <%} %>
                   <% if(u == null) { %>
                       <a href="login.jsp" class="btn btn-success btn-sm ml-1"><i class="fa-solid fa-eye"></i>VIEW</a>
                   <% } else { %>
                         <a href="view_book.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm ml-1"><i class="fa-solid fa-eye"></i>VIEW</a>
                   <% } %>
                   <a href="" class="btn btn-primary btn-sm ml-1">&#8377;<%=b.getPrice() %></a>
                 </div>
              </div>
             </div>
           </div>
           <%} %>
    
    </div>
    </div>
    <%@include file="all_component/footer.jsp" %>
</body>
</html>