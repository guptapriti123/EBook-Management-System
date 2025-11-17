<%@page import="com.entity.Book_details"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnection"%>
<%@page import="com.dao.BookDaoImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin: All Books</title>
<%@include file="allCSS.jsp" %>
</head>
<body style="background-color: #b0bec5">
<%@include file="navbar.jsp"%>

            <c:if test="${not empty succMsg}">
              <h4 class="text-center text-danger">${succMsg}</h4>
              <c:remove var="succMsg" scope="session"/>
            </c:if>
            <c:if test="${not empty failedMsg}">
              <h4 class="text-center text-danger">${failedMsg}</h4>
              <c:remove var="failedMsg" scope="session"/>
            </c:if>

<c:if test="${empty userobj}">
  <c:redirect url="../login.jsp"></c:redirect>
</c:if>
<table class="table table-striped bg-white mt-3">
  <thead style="background-color: #212121; color: #fafafa">
    <tr>
      <th scope="col">ID</th>
      <th scope="col">IMAGE</th>
      <th scope="col">BOOK NAME</th>
      <th scope="col">AUTHOR NAME</th>
      <th scope="col">PRICE</th>
       <th scope="col">CATEGORY</th>
        <th scope="col">STATUS</th>
         <th scope="col">ACTION</th>
    </tr>
  </thead>
  <tbody>
    <%
       BookDaoImpl dao = new BookDaoImpl(DBConnection.getConn());
       List<Book_details> list=dao.getAllBooks();
       for(Book_details b : list)
       {
     %>
     <tr>
      <td><%=b.getBookId() %></td>
      <td><img src="../all_component/book_img/<%=b.getPhotoName()%>" style="width:50px;height:50px"></td>
      <td><%=b.getBookName() %></td>
      <td><%=b.getAuthor() %></td>
      <td><%=b.getPrice() %></td>
      <td><%=b.getBookCategory() %></td>
      <td><%=b.getStatus() %></td>
      <td>
        <a href="edit_books.jsp?id=<%=b.getBookId()%>" class="btn btn-sm btn-primary"><i class="fa-solid fa-pen-to-square"></i>&nbsp;Edit</a>
        <a href="../delete?id=<%=b.getBookId() %>" class="btn btn-sm btn-danger"><i class="fa-solid fa-trash"></i>&nbsp;Delete</a>
      </td>
    </tr>
     <%  
        }
     %>
     
  </tbody>
</table>
<div style="margin-top: 205px"><%@include file="footer.jsp" %></div>
</body>
</html>