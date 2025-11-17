<%@page import="com.entity.Book_details"%>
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
<title>Admin: Add Books</title>
<%@include file="allCSS.jsp" %>
</head>
<body style="background-color: #b0bec5">
<%@include file="navbar.jsp"%>

<c:if test="${empty userobj}">
  <c:redirect url="../login.jsp"></c:redirect>
</c:if>

<div class="container">
  <div class="row p-3">
     <div class="col-md-4 offset-md-4">
        <div class="card">
          <div class="card-body">
            <u><h4 class="text-center">EDIT BOOKS</h4></u>
            
            <%
              int id = Integer.parseInt(request.getParameter("id"));
              BookDaoImpl dao = new BookDaoImpl(DBConnection.getConn());
              Book_details b = dao.getBookById(id);
            %>
            
              <form action="../editbooks" method="post">
                <input type="hidden" name="id" value="<%=b.getBookId() %>">
              
                <div class="form-group">
                  <label for="exampleInputEmail1">Book Name*</label>
                  <input name="bname" type="text" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" value="<%=b.getBookName() %>">
                </div>

                <div class="form-group">
                   <label for="exampleInputEmail1">Author Name*</label>
                   <input name="author" type="text" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" value="<%=b.getAuthor() %>">
                </div>

                <div class="form-group">
                  <label for="exampleInputPassword1">Price*</label>
                  <input name="price" type="text" class="form-control" id="exampleInputPassword1" value="<%=b.getPrice() %>">
                </div>
                
                <div class="form-group">
                   <label for="inputState">Book Categories</label>
                   <select id="inputState" name="category" class="form-control">
                    <option value="" disabled>--select--</option>
                    <option value="New" <%= "New".equals(b.getBookCategory()) ? "selected" : "" %>>New Book</option>
                    <option value="Old" <%= "Old".equals(b.getBookCategory()) ? "selected" : "" %>>Old Book</option>
                   </select>
                </div>

                <div class="form-group">
                   <label for="inputState">Book Status</label>
                   <select id="inputState" name="status" class="form-control">
                   <option selected>--select--</option>
                      <%
                        if("Active".equals(b.getStatus()))
                        {
                      %>
                         <option value="Active">Active</option>  
                         <option value="Inactive">Inactive</option>                      
                      <%	
                        }
                        else
                        {
                      %>
                         <option value="Active">Active</option>
                         <option value="Inactive">Inactive</option>   
                      <%
                        }
                      %>                       
                  </select>
                 </div>
                <button type="submit" class="btn btn-primary">Update</button>
              </form>
          </div>
        </div>
     </div>
  </div>
</div>
<div><%@include file="footer.jsp" %></div>
</body>
</html>