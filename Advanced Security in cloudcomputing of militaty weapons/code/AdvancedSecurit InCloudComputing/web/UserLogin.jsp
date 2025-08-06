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
            table th{
                color:white;
            }
            input{
                width:300px;
                height:30px;
            }
        </style>
    </head>
    <body>
        <div id="main">
            <center><h1>ADVANCE SECURITY IN CLOUD COMPUTING FOR MILITARY WEAPON</h1></center> 
            <div id="links">
                  <ul>
                    <li><a href="UserLogin.jsp">USER</a></li>
                    
                    <li><a href="ScientistLogin.jsp">SCIENTIST</a></li>
                    <li><a href="AdminLogin.jsp">ADMIN</a></li>
                    <li><a href="index.html">HOME</a></li>
                </ul>
            </div> 
            <div id='abstract'>
                <form action="U_LoginAction.jsp" method="post">
                <table>
                    <H1 style="color:white;margin-left:100px;"><u>USER LOGIN</u></H1>
                    <tr><th>USERNAME</th><td><input type='text' name='uname'></td></tr>
                    <tr><th>PASSWORD</th><td><input type='password' name='pass'></td></tr>
                    <tr><td></td><td><input type='submit' value='submit'></td></tr>
                    <tr><td></td><td><font color="white">NEW USER?</font><a href="Register.jsp"><font color="red"><b>Register Here</b></font></a></td></tr>
                </table>
                </form>
            </div>
            <div id='image'style="border:none;">
                
            </div>
            
        </div>
    </body>
</html>
