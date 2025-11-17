<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin:Home</title>
<%@include file="allCSS.jsp" %>
<style type="text/css">
a
{
  text-decoration: none;
  color: black;
}
a:hover
{
  text-decoration: none;
  color: black;
}
</style>

</head>
<body style="background-color: #b0bec5">
<%@include file="navbar.jsp"%>

<c:if test="${empty userobj}">
  <c:redirect url="../login.jsp"></c:redirect>
</c:if>

<div class="container">
  <div class="row p-5">
  <div class="col-md-3">
     <a href="add_books.jsp">
        <div class="card">
           <div class="card-body text-center">
              <i class="fa-solid fa-square-plus fa-3x text-primary"></i><br>
              <h4>ADD BOOKS</h4>
              -------------------
           </div>
        </div>
      </a>  
     </div>
  
     <div class="col-md-3">
      <a href="all_books.jsp">
        <div class="card">
           <div class="card-body text-center">
              <i class="fa-solid fa-book-open fa-3x text-danger"></i><br>
              <h4>ALL BOOKS</h4>
              -------------------
           </div>
         </div>
       </a>
     </div>
     
     <div class="col-md-3">
      <a href="order.jsp">
        <div class="card">
           <div class="card-body text-center">
              <i class="fas fa-box-open fa-3x text-warning"></i><br>
              <h4>ORDERS</h4>
              -----------------
           </div>
        </div>
       </a>
     </div>
     
     <div class="col-md-3">
        <a data-toggle="modal" data-target="#exampleModalCenter">
          <div class="card">
           <div class="card-body text-center">
              <i class="fa-solid fa-right-from-bracket fa-3x text-success"></i><br>
              <h4>LOGOUT</h4>
              -----------------
           </div>
        </div>
        </a>
     </div>
     
  </div>
</div>

<!-- Modal -->
<div class="modal fade" id="exampleModalCenter" tabindex="-1" role="dialog" aria-labelledby="exampleModalCenterTitle" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="exampleModalLongTitle"></h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
      <div class="text-center">
         <h4>Do You Want To Logout</h4>
         <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
         <a href="../Logout" type="button" class="btn btn-primary">Logout</a>
      </div>
      </div>
      <div class="modal-footer">
      </div>
    </div>
  </div>
</div>

<div style="margin-top: 100px"><%@include file="footer.jsp" %></div>
</body>
</html>