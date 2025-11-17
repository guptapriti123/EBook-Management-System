<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>E:Book Login Page</title>
<%@include file="all_component/allCSS.jsp" %>
</head>
<body style="background-color:#9e9e9e">
   <%@include file="all_component/navbar.jsp" %>
   <div class="container p-2">
      <div class="row mt-2">
         <div class="col-md-4 offset-md-4">
            <div class="card">
               <div class="card-body">
                 <u><h3 class="text-center">LOGIN PAGE</h3></u>
                 
                 <c:if test="${not empty failedMsg}">
                   <h5 class="text-center text-danger">${failedMsg}</h5>
                   <c:remove var="failedMsg" scope="session"/>
                 </c:if>
                 <c:if test="${not empty succMsg}">
                   <h5 class="text-center text-success">${succMsg}</h5>
                   <c:remove var="succMsg" scope="session"/>
                 </c:if>
                 
                  <form action="login" method="post">
                     <div class="form-group">
                        <label for="exampleInputEmail1">Email address</label>
                        <input type="email" class="form-control" id="exampleInputEmail1" 
                        aria-describedby="emailHelp" required="required" name="email">
                     </div>
                     <div class="form-group">
                       <label for="exampleInputPassword1">Password</label>
                       <input type="password" class="form-control" id="exampleInputPassword1" required="required" name="password">
                     </div>
                      <div class="text-center"><button type="submit" class="btn btn-success">LOGIN</button><br>
                        <a href="register.jsp">Create Account</a>
                      </div>
                  </form>
               </div>
            </div>
         </div>
      </div> 
   </div>
   
   <%@include file="all_component/footer.jsp" %>
</body>
</html>