<%@page import="com.entity.Cart"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnection"%>
<%@page import="com.dao.CartDaoImpl"%>
<%@page import="com.entity.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="all_component/allCSS.jsp" %>
</head>
<body style="background-color:#9e9e9e">
<%@include file="all_component/navbar.jsp" %>

<c:if test="${empty userobj}">
   <c:redirect url="login.jsp"></c:redirect>
</c:if>

<c:if test="${not empty succMsg}">
  <div class="alert alert-success" role="alert">${succMsg}</div>
  <c:remove var="succMsg" scope="session"/>
</c:if>

<c:if test="${not empty failedMsg}">
  <div class="alert alert-danger text-center" role="alert">${failedMsg}</div>
  <c:remove var="failedMsg" scope="session"/>
</c:if>

<div class="container">
  <div class="row p-4">
    <div class="col-md-6">
       <div class="card bg-white">
         <div calss="card-body">
         <h3 class="text-center text-success p-2">Your Selected Items</h3>
           <table class="table table-striped">
               <thead>
                 <tr>
                   <th scope="col">Book Name</th>
                   <th scope="col">Author</th>
                   <th scope="col">Price</th>
                   <th scope="col">Action</th>
                 </tr>
               </thead>
               <tbody>
                  <%
                     User u = (User) session.getAttribute("userobj");
                     CartDaoImpl dao = new CartDaoImpl(DBConnection.getConn());
                     List<Cart> cart = dao.getBookByUser(u.getId());
                     Double totalPrice =0.00;
                     for(Cart c : cart)
                     {
                    	 totalPrice = c.getTotal_price();
                  %>
                        <tr>
                          <th scope="row"><%=c.getBookname()%></th>
                          <td><%=c.getAuthor()%></td>
                          <td><%=c.getPrice() %></td>
                          <td>
                             <a href="remove_book?bid=<%=c.getBid()%>&&uid=<%=c.getUid()%>" class="btn btn-sm btn-danger">Remove</a>
                          </td>
                        </tr> 
                  <%
                     }
                  %>
                    <tr>
                      <td>Total Price</td>
                      <td></td>
                      <td></td>
                      <td><%=totalPrice%></td>
                    </tr>
                 </tbody>
            </table>
         </div>
       </div>
    </div>
    
    <div class="col-md-6">
       <div class="card">
          <div class="card-body">
            <h3 class="text-center text-success">Your Details For Order</h3>
            <form action="order" method="post">
            <input type="hidden" value="${userobj.id}" name="id">
            <div class="form-row">
              <div class="form-group col-md-6">
                 <label for="inputEmail4">Name</label>
                 <input type="text" name="username" class="form-control" id="inputEmail4" value="${userobj.name}" required="required">
              </div>
              <div class="form-group col-md-6">
                 <label for="inputPassword4">Email</label>
                 <input type="email" name="email" class="form-control" id="inputPassword4" value="${userobj.email}" required="required">
             </div>
           </div>
           
           <div class="form-row">
              <div class="form-group col-md-6">
                 <label for="inputEmail4">Phone Number</label>
                 <input type="number" name="phone" class="form-control" id="inputEmail4" value="${userobj.phone}" required="required">
              </div>
              <div class="form-group col-md-6">
                 <label for="inputPassword4">Address</label>
                 <input type="text" name="address" class="form-control" id="inputPassword4" required="required">
             </div>
           </div>
           
           <div class="form-row">
              <div class="form-group col-md-6">
                 <label for="inputEmail4">Landmark</label>
                 <input type="text" name="land" class="form-control" id="inputEmail4" required="required">
              </div>
              <div class="form-group col-md-6">
                 <label for="inputPassword4">City</label>
                 <input type="text" name="city" class="form-control" id="inputPassword4" required="required">
             </div>
           </div>
           
           <div class="form-row">
              <div class="form-group col-md-6">
                 <label for="inputEmail4">State</label>
                 <input type="text" name="state" class="form-control" id="inputEmail4" required="required">
              </div>
              <div class="form-group col-md-6">
                 <label for="inputPassword4">Pin Code</label>
                 <input type="text" name="pin" class="form-control" id="inputPassword4" required="required">
             </div>
           </div>
           
           <div class="form-group">
             <label>Payment Mode</label>
             <select class="form-control" name="payment">
               <option value="noselect">----select----</option>
               <option value="COD">Cash On delivery</option>
             </select>
           </div>
           
           <div class="text-center">
              <button class="btn btn-warning">Order Now</button>
              <a href="index.jsp" class="btn btn-success">Continue Shopping</a>
           </div>
           
           </form>
          </div>
       </div>
    </div>
    
    
    
  </div>
</div>
</body>
</html>