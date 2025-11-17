<%@page import="com.entity.Book_Order"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnection"%>
<%@page import="com.dao.BookOrderDaoImpl"%>
<%@page import="com.entity.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EBook : Order</title>
<%@include file="all_component/allCSS.jsp" %>
</head>
<body style="background-color:#9e9e9e">
<%@include file="all_component/navbar.jsp" %>

<c:if test="${empty userobj}">
     <c:redirect url="login.jsp"></c:redirect>
  </c:if>

  <div class="container-fluid p-1">
  <h3 class="text-center text-danger">Your Order</h3>
     <table class="table table-striped bg-white mt-3">
        <thead class="bg-primary text-white">
          <tr>
            <th scope="col">Order Id</th>
            <th scope="col">Name</th>
            <th scope="col">Book Name</th>
            <th scope="col">Author</th>
            <th scope="col">Price</th>
            <th scope="col">Payment Type</th>
          </tr>
        </thead>
        <tbody>
        
        <%
           User u = (User) session.getAttribute("userobj");
           BookOrderDaoImpl dao = new BookOrderDaoImpl(DBConnection.getConn());
           List<Book_Order> blist = dao.getBook(u.getEmail());
           for(Book_Order b : blist)
           {
        %>
             <tr>
               <th scope="row"><%=b.getOrderId()%></th>
               <td><%=b.getUsername()%></td>
               <td><%=b.getBookName()%></td>
               <td><%=b.getAuthor()%></td>
               <td><%=b.getPrice()%></td>
               <td><%=b.getPatmentType()%></td>
            </tr>
        
        <%   
           }
        %>
        
       </tbody>
     </table>
  </div>


</body>
</html>