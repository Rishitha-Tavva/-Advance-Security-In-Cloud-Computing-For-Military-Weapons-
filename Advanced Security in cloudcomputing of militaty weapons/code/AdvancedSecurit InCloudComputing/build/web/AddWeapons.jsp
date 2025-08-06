<!DOCTYPE html>
<!--
To change this license header, choose License Headers in Project Properties.
To change this template file, choose Tools | Templates
and open the template in the editor.
-->
<%@page import="java.sql.*"%>
<%
                         Connection con=null;
            Statement st= null;
            ResultSet rs=null;
             ResultSet rs1=null;
             ResultSet rs2=null;
            int n=0;     

             try
                  {
                      Class.forName("com.mysql.jdbc.Driver");
             con = DriverManager.getConnection("jdbc:mysql://localhost:3306/military","root","root");
             st = con.createStatement();
             rs=st.executeQuery("select max(id) from weapon");
             if(rs.next())
             {
                 if(rs.getInt(1)==0)
            {
            n=1; 
          
            }
            else
            {
                
                n=rs.getInt(1)+1;
                
                //out.println(id3);
               session.setAttribute("id",n);
            }
             }
                  }
             catch(Exception e)
                     {
                     out.println(e);
                     }

                         %>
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
                margin-bottom:300px;
                background-image:url(images/indian-army.png);
             background-repeat: no-repeat;
             background-size:300px 300px;
            }
             
        </style>
    </head>
    <body>
        <div id="main">
            <center><h1>ADVANCE SECURITY IN CLOUD COMPUTING FOR MILITARY WEAPON</h1></center> 
            
            <div id="links">
                <ul><li><a style="margin-left:60px;" href="ScientistLogin.jsp">LogOut</a></li>
                    <li><a href="ViewRequest.jsp">View Request</a></li>
                    <li><a href="WeaponsList.jsp">Weapons list</a></li>
                    <li><a href="AddWeapons.jsp">Add Weapons</a></li>
                       <li><a style="margin-left:60px;" href="S_Home.jsp">HOME</a></li>
                       
                       
                      
                </ul>
            
            </div> 
            <div id="add" style="margin-top:200px;margin-left: 350px;">
                <form action="WeaponAction" name="weapon" method="post" enctype="multipart/form-data">
                    <h2 style="margin-left:150px;color:green;">Add Weapon Here</h2>
                <table>
                    <tr><th>ID</th><td><input type="text" name="id" value="<%=n%>" readonly></td></tr>
                    <tr><th>Weapon Name</th><td><input type="text" name="name"></td></tr>
                   
                   
                    <tr><th>Weapon image</th><td><input type="file" name="file"></td></tr>
                    <tr><td></td><td><input type="submit" value="ADD"></td></tr>
                    <tr><td></td><td><a href="AddWeaponsCode.jsp"><font color="blue">Click To Add Code</font></a></td></tr>
                </table>
                </form>
            </div>
            
            
        </div>
    </body>
</html>
