<!DOCTYPE html>
<!--
To change this license header, choose License Headers in Project Properties.
To change this template file, choose Tools | Templates
and open the template in the editor.
-->
         
            
<html>
    <head>
        <title>Advanced Security</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
         <link href="style.css" type="text/css" rel="stylesheet">
        <style>
            #main{
                height:800px;
             background-image:url(images/imag.jpg);
             background-repeat: no-repeat;
             background-size:100% 800px;
             background-attachment: fixed;
            }
            table th{
                color:green;
            }
            input{
                width:300px;
                height:30px;
            }
            #image{
                
                border:none;
                width:300px;
                height:300px;
                margin-top:70px;
               float:right;
               margin-right:530px;
               
                background-image:url(images/indian-army.png);
             background-repeat: no-repeat;
             background-size:300px 300px;
            }
           
            table tr th{
                width:100px;
                height:40px;
                color:white;
                background-color:blue;
            }
            table tr td{
                
                color:blueviolet;
               background-color:lightgreen; 
            }
            
             
        </style>
    </head>
    <body>
        <div id="main">
            <center><h1>ADVANCE SECURITY IN CLOUD COMPUTING FOR MILITARY WEAPON</h1></center> 
            
            <div id="links">
                <ul><li><a style="margin-left:60px;" href="UserLogin.jsp">LogOut</a></li>
                    <li><a href="ViewResponse.jsp">View Response</a></li>
                    
                    <li><a href="ViewWeapons.jsp">View Weapons</a></li>
                       <li><a style="margin-left:60px;" href="UserHome.jsp">HOME</a></li>
                      
                </ul>
            
            </div>
            <div id='image'>
                <%String username=(String)session.getAttribute("username");
                String email=(String)session.getAttribute("email");%>
                <font color="white" size="8" style="margin-left:300px;">welcome:<%=username%></font>
                
            </div>
            <div id="add" style="margin-top:200px;margin-left:300px;margin-right:100px;">
              
                    <h2 style="margin-left:290px;color:green;">Weapons List</h2>
                    <table style="margin-left:200px;">
                        <tr>
                        <th>Weapon Name</th>
                        <th>Weapon Image</th>
                        <th>Send Request</th>
                       
                        </tr>
                    <%@page import="java.sql.*"%>
<%
                         Connection con=null;
            Statement st= null;
            ResultSet rs=null;
             ResultSet rs1=null;
             ResultSet rs2=null;
              

             try
                  {
                      Class.forName("com.mysql.jdbc.Driver");
             con = DriverManager.getConnection("jdbc:mysql://localhost:3306/military","root","root");
             st = con.createStatement();
             
             rs=st.executeQuery("select * from weapon");
             while(rs.next())
             {%>
             <tr>
                 <td><%=rs.getString(1)%></td>
                 <td><image src="view.jsp?id=<%=rs.getString("id")%>"width="50" height="50"/></td>
                 <td><a href="Request.jsp?wname=<%=rs.getString(1)%>&id=<%=rs.getString("id")%>&email=<%=email%>"><input type="button" value="Request" style="width:80px"/></a></td>
             </tr>
                    <% }
                  }
             catch(Exception e)
                     {
                     out.println(e);
                     }

                         %>
                </table>
                
            </div>
            
            
        </div>
    </body>
</html>
