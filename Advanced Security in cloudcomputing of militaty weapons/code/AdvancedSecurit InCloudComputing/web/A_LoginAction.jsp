<%-- 
    Document   : A_LoginAction
    Created on : Apr 4, 2018, 3:57:07 PM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%String uname=request.getParameter("uname");
String pass=request.getParameter("pass");
if(uname.equals("admin")&& pass.equals("admin")){
  response.sendRedirect("A_Home.jsp?msg=login success");  
}else{
   response.sendRedirect("AdminLogin.jsp?msg=login failed"); 
}

%>
