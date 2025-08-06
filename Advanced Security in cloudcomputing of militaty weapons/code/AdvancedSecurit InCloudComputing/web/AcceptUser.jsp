<%-- 
    Document   : Request
    Created on : Apr 12, 2018, 12:26:47 PM
    Author     : Acer
--%>

<%@page import="java.util.UUID"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="java.util.Random"%>
<%@page import="action.Mail"%>
<%
String email=request.getParameter("email");

try
                  {
                      String Pid=UUID.randomUUID().toString().substring(0,6);
                    
                      Class.forName("com.mysql.jdbc.Driver");
             Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/military","root","root");
            
             Statement st = con.createStatement();
             int i=st.executeUpdate("update user set status='authorized',password='"+Pid+"' where email='"+email+"'");
            if(i>0)
             {

String msg="Your Password"+Pid+".\n\n Your Successfully Accepted By Admin";
String userid="";
Mail m=new Mail();
m.secretMail(msg,email,email);
%>
             <script type="text/javascript">
                 window.alert("Authorized successfully");
                 window.location="Users_List.jsp";
                 </script>
             <%}else{
%>
             <script type="text/javascript">
                 window.alert("Authorization  Failed");
                 window.location="Users_List.jsp";
                 </script>
             <%
}
  }catch(Exception e){
                      out.println(e);
                  }


%>