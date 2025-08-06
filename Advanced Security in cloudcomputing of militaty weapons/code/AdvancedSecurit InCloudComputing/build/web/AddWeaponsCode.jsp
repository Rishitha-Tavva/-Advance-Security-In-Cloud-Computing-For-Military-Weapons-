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
                    <li><a href="SendActivationCode.jsp">Send Activation Code</a></li>
                    <li><a href="WeaponsList.jsp">Weapons list</a></li>
                    <li><a href="AddWeapons.jsp">Add Weapons</a></li>
                    
                       <li><a style="margin-left:60px;" href="S_Home.jsp">HOME</a></li>
                       
                       
                      
                </ul>
            
            </div> 
           <center><h2><font color="green">Image Added Successfully...</font></h2></center>
            <div id="add" style="margin-top:200px;margin-left: 350px;">
                <form action="WeaponCode" name="weapon" method="post" enctype="multipart/form-data">
                    <h2 style="margin-left:150px;color:green;">Add Weapon Here</h2>
                <table>
                    <%int id=(int)session.getAttribute("id");%>
                    <tr><th></th><td><input type="hidden" name="id" value="<%=id%>"></td></tr>
                     <tr><th>Add Weapon Code</th><td><input type="file" name="code" required=""></td></tr>
                    <tr><td></td><td><input type="submit" value="ADD"></td></tr>
                </table>
                </form>
            </div>
            
            
        </div>
    </body>
</html>
