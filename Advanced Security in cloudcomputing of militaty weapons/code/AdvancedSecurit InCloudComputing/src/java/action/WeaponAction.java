/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package action;

import com.sun.org.apache.xerces.internal.impl.dv.util.Base64;
import com.oreilly.servlet.MultipartRequest;
import java.io.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.InputStream;
import java.sql.Connection;
import java.util.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.annotation.*;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.text.*;

@WebServlet("/WeaponAction")
@MultipartConfig(maxFileSize = 16177215)


/**
 *
 * @author Acer
 */
public class WeaponAction extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    final String filepath = "E:/";
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
             
int id=Integer.parseInt(request.getParameter("id"));
System.out.println(id);
String weaponname=request.getParameter("name");
System.out.println(weaponname);

Part part = request.getPart("file");
InputStream inputStream=null;
String filename=null;
if(part!=null){
    inputStream=part.getInputStream();
    filename=part.getSubmittedFileName();
    System.out.println("============"+filename);
}
           
          Connection con=database.getCon();
         
PreparedStatement pst=con.prepareStatement("insert into weapon values(?,?,?,?,?,now(),?,?,?)");  
pst.setString(1,weaponname);
pst.setString(2,"waiting");
pst.setString(3,"waiting");
pst.setString(4,"waiting");
pst.setString(5,"waiting");

if(inputStream!=null){
pst.setBlob(6,inputStream);
}
pst.setInt(7,id);
pst.setString(8,filename);
int i=pst.executeUpdate();

           if(i>0){
               HttpSession session=request.getSession();
                       session.setAttribute("id",id);
              response.sendRedirect("AddWeaponsCode.jsp"); 
           }else{
            response.sendRedirect("AddWeapons.jsp?msg=upload failed");    
           }
           
        }catch(Exception e){
            System.out.println(e);
        }
    }
    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
