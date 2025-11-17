<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EBook : Setting</title>
<%@include file="all_component/allCSS.jsp" %>
<style type="text/css">
a{
text-decoration: none;
color: black;
}
a:hover {
	text-decoration: none;
}
</style>
</head>
<body style="background-color:#9e9e9e">
  <%@include file="all_component/navbar.jsp" %>
  
  <div class="container">
    <div class="row p-5">
       <div class="col-md-6 mb-3">
          <a href="Edit_Profile.jsp">
            <div class="card h-100">
              <div class="card-body text-center">
                 <div class="text-primary">
                   <i class="fa-solid fa-user-pen fa-3x"></i>
                 </div>
                 <h4>Login & Security</h4>
                 <p>Edit Profile</p>
              </div>
            </div>
          </a> 
       </div>
              
       <div class="col-md-6 mb-3">
          <a href="order.jsp">
            <div class="card h-100">
              <div class="card-body text-center">
                 <div class="text-danger">
                   <i class="fa-solid fa-box-open fa-3x"></i>
                 </div>
                 <h4>My Order</h4>
                 <p>Track your Order</p>
              </div>
            </div>
          </a> 
       </div>
       
       <div class="col-12 mb-3 d-flex justify-content-center">
          <a href="helpline.jsp" style="width: 100%; max-width: 500px;">
            <div class="card h-100">
              <div class="card-body text-center">
                 <div class="text-success">
                   <i class="fa-solid fa-circle-user fa-3x"></i>
                 </div>
                 <h4>Help Center</h4>
                 <p>24*7 Service</p>
              </div>
            </div>
          </a> 
       </div>
    </div>
  </div>
  
  
<%@include file="all_component/footer.jsp" %>
</body>
</html>