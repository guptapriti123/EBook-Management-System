<%@page import="com.entity.User"%>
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
<title>EBook: All New Book</title>
<%@ include file="all_component/allCSS.jsp" %>
<style type="text/css">
#toast {
	min-width: 300px;
	position: fixed;
	bottom: 30px;
	left: 50%;
	margin-left: -125px;
	background: #333;
	padding: 10px;
	color: white;
	text-align: center;
	z-index: 1;
	font-size: 18px;
	visibility: hidden;
	box-shadow: 0px 0px 100px #000;
}

#toast.display {
	visibility: visible;
	animation: fadeIn 0.5, fadeOut 0.5s 2.5s;
}

@keyframes fadeIn {from { bottom:0;
	opacity: 0;
}

to {
	bottom: 30px;
	opacity: 1;
}

}
@keyframes fadeOut {form { bottom:30px;
	opacity: 1;
}

to {
	bottom: 0;
	opacity: 0;
}
}
.crd-ho:hover{
  transform: scale(1.05);
}
</style>
</head>
<body style="background-color:#9e9e9e">
<%
   User u =(User)session.getAttribute("userobj");
%>
<c:if test="${not empty addCart}">
<div id="toast"> ${addCart} </div>

<script type="text/javascript">
		showToast();
		function showToast(content)
		{
		    $('#toast').addClass("display");
		    $('#toast').html(content);
		    setTimeout(()=>{
		        $("#toast").removeClass("display");
		    },2000)
		}	
</script>
<c:remove var="addCart" scope="session"/>
</c:if>

<%@include file="all_component/navbar.jsp" %>
  <div class="container-fluid">
    <div class="row p-3">
      <%
              //int id = Integer.parseInt(request.getParameter("id"));
              BookDaoImpl dao = new BookDaoImpl(DBConnection.getConn());
              List<Book_details> list = dao.getAllNewBook();
              for(Book_details b : list)
              {
           %>
           <div class="col-md-3">
             <div class="card crd-ho mt-3">
              <div class="card-body text-center">
                <img src="all_component/book_img/<%=b.getPhotoName()%>" style="height:150px; width:150px" class="img-thumbnail"><br>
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
    </div>
    <%@include file="all_component/footer.jsp" %>
</body>
</html>