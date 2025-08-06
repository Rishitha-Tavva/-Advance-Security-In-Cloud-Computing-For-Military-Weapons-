<%-- 
    Document   : U_LoginAction
    Created on : Apr 4, 2018, 3:50:09 PM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import="action.database" %>
<%
String username=request.getParameter("uname");
String password=request.getParameter("pass");
try{
   Connection con=database.getCon();
   Statement st=con.createStatement();
   ResultSet rs=st.executeQuery("select * from user where username='"+username+"'and password='"+password+"'");
while(rs.next()){
    session.setAttribute("email",rs.getString("email"));
    session.setAttribute("username",username);
  response.sendRedirect("UserHome.jsp?msg=Login success");  
}
     response.sendRedirect("UserLogin.jsp?msg=Loginfailed");  

}catch(Exception e){
   out.println(e); 
}


%>