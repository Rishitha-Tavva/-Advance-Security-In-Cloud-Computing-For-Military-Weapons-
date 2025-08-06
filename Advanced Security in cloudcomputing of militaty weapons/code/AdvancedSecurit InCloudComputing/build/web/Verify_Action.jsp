<%-- 
    Document   : Verify_Action
    Created on : Apr 13, 2018, 7:37:06 AM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
    String id=request.getParameter("id");
    String skey=request.getParameter("skey");
String email=(String)session.getAttribute("email");

try
             {
                      Class.forName("com.mysql.jdbc.Driver");
             Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/military","root","root");
            
             Statement st = con.createStatement();
            ResultSet rs=st.executeQuery("select * from request where wid='"+id+"'and skey='"+skey+"'and remail='"+email+"'");
            while(rs.next())
             {
               Statement s = con.createStatement();
            ResultSet r=s.executeQuery("select * from weapon where id='"+id+"'");
           while(r.next())
             {
                 String photoname=r.getString("photoname");
             
           session.setAttribute("filename",photoname);
             session.setAttribute("id",id); 
response.sendRedirect("download.jsp");

}
             }
%>
             <script type="text/javascript">
                 window.alert("Verified Failed");
                 window.location="Verify.jsp";
                 </script>
             <%
                 
             }catch(Exception e){
                 out.println(e);
             }




%>