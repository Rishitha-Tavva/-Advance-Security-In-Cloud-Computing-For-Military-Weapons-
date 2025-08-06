<%-- 
    Document   : Request
    Created on : Apr 12, 2018, 12:26:47 PM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%String id=request.getParameter("id");
String wname=request.getParameter("wname");
String email=request.getParameter("email");
try
                  {
                      Class.forName("com.mysql.jdbc.Driver");
             Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/military","root","root");
             Statement s = con.createStatement();
             ResultSet rs=s.executeQuery("select count(*) from request where wid='"+id+"'");
             while(rs.next()){
                 if(rs.getInt(1)==0){
                     
                 
             Statement st = con.createStatement();
             int i=st.executeUpdate("insert into request values('"+email+"','"+wname+"','"+id+"',now(),'waiting','waiting','waiting','waiting')");
            if(i>0)
             {%>
             <script type="text/javascript">
                 window.alert("Requested successfully");
                 window.location="ViewWeapons.jsp";
                 </script>
             <%}else{
%>
             <script type="text/javascript">
                 window.alert("Request Failed");
                 window.location="ViewWeapons.jsp";
                 </script>
             <%
}
  
}
}%>
<script type="text/javascript">
                 window.alert("Already Requested for this weapon");
                 window.location="ViewWeapons.jsp";
                 </script>
<%}catch(Exception e){
                      out.println(e);
                  }


%>