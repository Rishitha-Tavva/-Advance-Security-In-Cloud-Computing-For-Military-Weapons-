<%-- 
    Document   : A_LoginAction
    Created on : Apr 4, 2018, 3:57:07 PM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%String uname=request.getParameter("uname");
String pass=request.getParameter("pass");
if(uname.equals("scientist")&& pass.equals("scientist")){
  response.sendRedirect("S_Home.jsp?msg=login success");  
}else{
   response.sendRedirect("ScientistLogin.jsp?msg=login failed"); 
}

%>
