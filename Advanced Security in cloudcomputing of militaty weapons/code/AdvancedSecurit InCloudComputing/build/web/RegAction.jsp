<%-- 
    Document   : RegAction
    Created on : Apr 4, 2018, 3:41:46 PM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import="action.database" %>
<%@page import="java.util.*" %>
<%
String username=request.getParameter("uname");

String email=request.getParameter("email");
String mobile=request.getParameter("mobile");
String address=request.getParameter("address");

try{
    
   
   Connection con=database.getCon();

       
   
   Statement st=con.createStatement();
   int i=st.executeUpdate("insert into user values('"+username+"','waiting','"+email+"','user','"+mobile+"','"+address+"','waiting')");
if(i>0){
  response.sendRedirect("UserLogin.jsp?msg=Registration success");  
}else{
     response.sendRedirect("Register.jsp?msg=Registration failed");  
}
   
   
   
}catch(Exception e){
   out.println(e); 
}



%>