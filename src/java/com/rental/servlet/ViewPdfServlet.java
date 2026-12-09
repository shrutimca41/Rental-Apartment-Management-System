package com.rental.servlet;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ViewPdfServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1️⃣ Get filename coming from JSP
        String filename = request.getParameter("filename");

        // 2️⃣ Your folder path where files are stored — CHANGE IF NEEDED
        String uploadPath = System.getenv("UPLOAD_DIR");
        if (uploadPath == null || uploadPath.isEmpty()) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "UPLOAD_DIR environment variable is not configured");
            return;
        }
        String filePath = uploadPath + filename;

        // 3️⃣ Debug print — this tells you EXACT path servlet is searching
        System.out.println("Looking for file at: " + filePath);

        // 4️⃣ Now check if file exists
        File pdfFile = new File(filePath);
        if (!pdfFile.exists()) {
            System.out.println("File NOT found!");
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        // 5️⃣ If exists → open
        response.setContentType("application/pdf");
        FileInputStream fis = new FileInputStream(pdfFile);
        org.apache.commons.io.IOUtils.copy(fis, response.getOutputStream());
        response.getOutputStream().flush();
    }
}
