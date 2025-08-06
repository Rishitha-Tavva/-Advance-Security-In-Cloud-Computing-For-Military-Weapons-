<%-- 
    Document   : Request
    Created on : Apr 12, 2018, 12:26:47 PM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="java.util.Random"%>
<%@page import="action.Mail"%>
<%int id=Integer.parseInt(request.getParameter("id"));
String email=(String)session.getAttribute("email");
try
                  {
                      Random r=new Random();
int k=r.nextInt(100000-50000)+50000;
                      Class.forName("com.mysql.jdbc.Driver");
             Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/military","root","root");
            
             Statement st = con.createStatement();
             int i=st.executeUpdate("update request set status1='accepted',skey2='"+k+"' where remail='"+email+"'and wid='"+id+"'");
            if(i>0)
             {

String msg="Download key"+k;
String msg1="YourSuccessfullyAcceptedByAdmin";
Mail m=new Mail();
m.secretMail(msg,email,email);
%>
             <script type="text/javascript">
                 window.alert("Request Accept successfully");
                 window.location="View_Request.jsp";
                 </script>
             <%}else{
%>
             <script type="text/javascript">
                 window.alert("Request  Accept Failed");
                 window.location="View_Request.jsp";
                 </script>
             <%
}
  }catch(Exception e){
                      out.println(e);
                  }


%>