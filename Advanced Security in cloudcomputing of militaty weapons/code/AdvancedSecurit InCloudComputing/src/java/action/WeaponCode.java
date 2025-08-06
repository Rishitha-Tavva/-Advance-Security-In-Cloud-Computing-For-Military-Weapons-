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

@MultipartConfig(maxFileSize = 16177215)


/**
 *
 * @author Acer
 */
public class WeaponCode extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    final String filepath = "D:/project/";
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
              MultipartRequest m = new MultipartRequest(request, filepath);
    HttpSession session=request.getSession();
    int id=(int)session.getAttribute("id");
      File file = m.getFile("code");
       String filename=file.getName();
   System.out.println(filename);
   
  BufferedReader br = new BufferedReader(new FileReader(file));
            StringBuffer sb = new StringBuffer();
            String temp = null;

            while ((temp = br.readLine()) != null) {
                sb.append(temp);
                
            }
           String data=sb.toString();
           System.out.println("++++++"+data);
           //secretkey generating
           KeyGenerator keygen=KeyGenerator.getInstance("AES");
           keygen.init(128);
           SecretKey s=keygen.generateKey();
           //converting secret keyto string
           byte[] b=s.getEncoded();//encoding secret key
           String skey=Base64.encode(b);
           System.out.println("secret key:"+skey);
           //creating object for encryption class and calling method by passing values
         String cipher=new encryption().encrypt(data,s);
         System.out.println("+++"+cipher);
         //to get file extention
          Connection con=database.getCon();
          Statement st=con.createStatement();
         int i=st.executeUpdate("update weapon set filename='"+filename+"',data='"+data+"',skey='"+skey+"',cipher='"+cipher+"' where id='"+id+"'");
              //cloud start
           File f = new File("D:\\project\\",file.getName());
                                FileWriter fw = new FileWriter(f);
                                fw.write(cipher);
                                fw.close();
                                Ftpcon ftpcon = new Ftpcon();
                                ftpcon.upload(f, filename);
           if(i>0){
              response.sendRedirect("AddWeaponsCode.jsp?msg=uploaded success"); 
           }else{
               session.setAttribute("id",id);
            response.sendRedirect("AddWeaponsCode.jsp?msg=upload failed");    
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
