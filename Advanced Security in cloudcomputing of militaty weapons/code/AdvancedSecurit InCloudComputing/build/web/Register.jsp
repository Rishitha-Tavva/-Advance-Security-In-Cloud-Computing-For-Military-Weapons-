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
            select{
                 width:300px;
                height:30px;
            }
        </style>
        <script>
            function validate(){
                var a=document.reg.uname.value;
                var b=document.reg.pass.value;
                var c=document.reg.email.value;
                var d=document.reg.mobile.value;
                var e=document.reg.address.value;
                if(a==""){
                    alert("please enter username");
                    document.reg.uname.focus();
                    return false;
                }
                if(document.reg.uname.value.match(/^[0-9]+$/)){
                    alert("Not Allowed Only Numbers Ex[example123 or Example]");
                    document.reg.uname.focus();
                    return false;
                }
                if(b==""){
                    alert("Please Enter Password");
                    document.reg.pass.focus();
                    return false;
                }
                
                if(document.reg.pass.value.length<8){
                    alert("Password Min 8 Characters");
                    document.reg.pass.focus();
                    return false;
                }
                if(c==""){
                    alert("Please Enter EmailID");
                    document.reg.email.focus();
                    return false;
                }
                if(c.indexOf("@",0)<0){
                    alert("@gmail missing");
                    document.reg.email.focus();
                    return false;
                }
                if(c.indexOf(".com",0)<0){
                    alert(".com missing");
                    document.reg.email.focus();
                    return false;
                }
                if(d==""){
                    alert("Please Enter Mobile Number");
                    document.reg.mobile.focus();
                    return false;
                }
                
                if(d.length<10){
                    alert("Number should be 10 digits");
                    document.reg.mobile.focus();
                    return false;
                }
                if(d.length>10){
                    alert("Number should be 10 digits");
                    document.reg.mobile.focus();
                    return false;
                }
                if(e==""){
                    alert("Please Enter Address");
                    document.reg.address.focus();
                    return false;
                }
                return true;
            }
            </script>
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
                <form action="RegAction.jsp" name="reg" onsubmit="return validate()">
                <table>
                    <H1 style="color:white;margin-left:100px;"><u>Register Here</u></H1>
                    <tr><th>USERNAME</th><td><input type='text' name='uname'></td></tr>
                   
                    <tr><th>EMAIL</th><td><input type='text' name='email'></td></tr>
                    <tr><th>MOBILE</th><td><input type='number' name='mobile'></td></tr>
                    <tr><th>ADDRESS</th><td><input type='text' name='address'></td></tr>
                    <tr><td></td><td><input type='submit' value='Register'></td></tr>
                </table>
                </form>
            </div>
            <div id='image'>
                
            </div>
            
        </div>
    </body>
</html>
