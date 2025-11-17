<%@page import="com.entity.User"%>
<%@page import="com.entity.Book_details"%>
<%@page import="java.util.List"%>
<%@page import="com.dao.BookDaoImpl"%>
<%@page import="com.DB.DBConnection"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>E-Book System Insert</title>
<%@ include file="all_component/allCSS.jsp" %>
<style type="text/css">
.back-image
{
   background: url("image/home2.webp");
   height: 110vh;
   width: 100%;
   background-repeat: no-repeat;
   background-size: cover;
}
h2{
  color: white;
  text-align: center;
}
.crd-ho:hover{
  transform: scale(1.05);
}
</style>
</head>
<body>
<%
   User u =(User)session.getAttribute("userobj");
%>
<%@include file="all_component/navbar.jsp" %>
    <div class="container-fluid back-image"></div><br/>
    
    <% Connection conn = DBConnection.getConn();%>
    
    
<!-- Start Recent Book -->    
    <div class="container-fluid" style="background-color:#9e9e9e">
          <h3 style="background-color:#ff4081; color: white;text-align: center;">RECENT BOOK</h3>
        <div class="row">
        
        <%
        BookDaoImpl dao2 = new BookDaoImpl(DBConnection.getConn());
        List<Book_details> list2 = dao2.getRecentBook();
        for(Book_details b : list2)
        {       
        %>                
           <div class="col-md-3">
           <div class="card crd-ho">
              <div class="card-body text-center">
                 <img alt="" src="all_component/book_img/<%=b.getPhotoName()%>" style="height: 200px ; width: 200px" class="img-thumblin">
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
       <div class="text-center mt-3 pb-3">
           <a href="all_recent_book.jsp" class="btn btn-danger btn-sm text-white">VIEW ALL</a>
       </div>
    </div>
<!-- End Recent Book --> 

<hr/>

<!-- Start New Book -->    
    <div class="container-fluid mt-3" style="background-color:#9e9e9e">
          <h3 style="background-color:#ff4081; color: white;text-align: center;">NEW BOOK</h3>
        <div class="row">
           
           
           <%
              BookDaoImpl dao = new BookDaoImpl(DBConnection.getConn());
              List<Book_details> list = dao.getNewBook();
              for(Book_details b : list)
              {
           %>
           <div class="col-md-3">
             <div class="card crd-ho">
              <div class="card-body text-center">
                <img src="all_component/book_img/<%=b.getPhotoName()%>" style="height:200px; width:200px" class="img-thumbnail"><br>
                <p><b><%= b.getBookName() %></b><br>
                  By : <%= b.getAuthor() %><br>
                  Category : <%= b.getBookCategory() %></p>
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
                  <a href="" class="btn btn-primary btn-sm ml-1">&#8377;<%= b.getPrice() %></a>
               </div>
             </div>
            </div>
           </div> 
           <%
              }            
           %> 
       </div>
       <div class="text-center mt-3 pb-3">
           <a href="all_new_book.jsp" class="btn btn-danger btn-sm text-white">VIEW ALL</a>
       </div>
    </div>
<!-- End New Book -->  

<hr/>

<!-- Start Old Book -->    
    <div class="container-fluid mt-3" style="background-color:#9e9e9e">
          <h3 style="background-color:#ff4081; color: white;text-align: center;">OLD BOOK</h3>
        <div class="row">
        <%
        BookDaoImpl dao3 = new BookDaoImpl(DBConnection.getConn());
        List<Book_details> list3 = dao3.getOldBook();
        for(Book_details b : list3)
        {       
        %>                
           <div class="col-md-3">
           <div class="card crd-ho">
              <div class="card-body text-center">
                 <img alt="" src="all_component/book_img/<%=b.getPhotoName()%>" style="height: 200px ; width: 200px" class="img-thumblin">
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
       <div class="text-center mt-3 pb-3">
           <a href="all_old_book.jsp" class="btn btn-danger btn-sm text-white">VIEW ALL</a>
       </div>
    </div>
<!-- End Old Book --> 


<%@include file="all_component/footer.jsp" %>
</body>
</html>