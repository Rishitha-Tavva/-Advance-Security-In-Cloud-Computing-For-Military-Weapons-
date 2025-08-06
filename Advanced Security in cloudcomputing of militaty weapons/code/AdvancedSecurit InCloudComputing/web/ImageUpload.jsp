<% String email=(String)session.getAttribute("email");%>

<%@page import="action.database"%>
<%@page import="util.ContentExtractor"%>
<%@page import="java.io.InputStream"%>
<%@page import="org.apache.commons.io.IOUtils"%>
<%@page import="org.apache.commons.fileupload.FileItem"%>
<%@page import="java.util.List"%>
<%@page import="java.util.*"%>
<%@page import="java.util.Iterator"%>
<%@page import="org.apache.commons.fileupload.servlet.ServletFileUpload"%>
<%@page import="org.apache.commons.fileupload.disk.DiskFileItemFactory"%>
<%@page import="java.io.File"%>
<%@page import="java.io.InputStream"%>
<%@page import="java.io.FileOutputStream"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.io.FileFilter" %>
<%
    
%>
<html>
    <head>
        <title>
        </title>
    </head>
    <body>
        <%
        Connection conn=null;
        PreparedStatement pstmt = null;  
        try {
            Date d=new Date();
            String cdate=d.toString();
            
            int id=Integer.parseInt(request.getParameter("id"));
System.out.println(id);
String weaponname=request.getParameter("name");

            File f = null;
            DiskFileItemFactory diskFile = new DiskFileItemFactory();
            diskFile.setSizeThreshold(1 * 1024 * 1024 * 1024);
            diskFile.setRepository(f);
                        
            ServletFileUpload sfu = new ServletFileUpload(diskFile);
            List item = sfu.parseRequest(request);
            Iterator itr = item.iterator();
            FileItem items = (FileItem) itr.next();
            String str = ContentExtractor.getStringFromInputStream(items.getInputStream());
            InputStream input = items.getInputStream();
            int size=input.available();
            
            System.out.println("file name is " +items.getName());
                       
            conn = new database().getCon();
            PreparedStatement pst=conn.prepareStatement("insert into weapon values(?,?,?,?,?,?,?,?,?)");  
//            pstmt = conn.prepareStatement("insert into local (file_name1, size1, file1, image1) values(?,?,?,?)");
            pst.setString(1,weaponname);
pst.setString(2,"waiting");
pst.setString(3,"waiting");
pst.setString(4,"waiting");
pst.setString(5,"waiting");
pst.setString(6,cdate);
pst.setBinaryStream(7, items.getInputStream(),items.getInputStream().available());
pst.setInt(8,id);
pst.setString(9,items.getName());
             
            int i =   pstmt.executeUpdate();
            if(i!=0){
                 %>
        <script type="text/javascript">
            window.alert("App_uploaded_successfully...");
            window.location="AddWeaponsCode.jsp";
            </script>
            <%  
               
            }
            else{
 %>
        <script type="text/javascript">
            window.alert("Uploading_failed...");
            window.location="AddWeapons.jsp";
            </script>
            <%  

           }
        } catch(Exception ex){

%>
        <script type="text/javascript">
            window.alert("Uploading_error...");
            window.location="AddWeapons.jsp";
            </script>
            <%  
            
                out.println(ex);
        } 
%>
    </body>
</html>