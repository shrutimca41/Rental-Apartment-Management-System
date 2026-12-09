<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.io.*, java.util.*" %>
<%@ page import="org.apache.commons.fileupload.*, org.apache.commons.fileupload.disk.*, org.apache.commons.fileupload.servlet.*" %>
<%@ page import="com.rental.util.DBConnection" %>

<%
    
    Boolean otpVerified = (Boolean) session.getAttribute("otpVerified");
if (otpVerified == null || !otpVerified) {
    response.sendRedirect("profile.jsp?error=otp_not_verified");
    return;
}

    if (!ServletFileUpload.isMultipartContent(request)) {
        response.sendRedirect("profile.jsp?error=invalid_form");
        return;
    }

    DiskFileItemFactory factory = new DiskFileItemFactory();
    ServletFileUpload upload = new ServletFileUpload(factory);
    upload.setSizeMax(10 * 1024 * 1024); // 10MB

    String name = null, email = null, phone = null, userType = null;
    FileItem aadharFile = null, panFile = null;

    try {
        List<FileItem> items = upload.parseRequest(request);

        for (FileItem item : items) {
            if (item.isFormField()) {
                if ("name".equals(item.getFieldName())) name = item.getString("UTF-8");
                if ("email".equals(item.getFieldName())) email = item.getString("UTF-8");
                if ("phone".equals(item.getFieldName())) phone = item.getString("UTF-8");
                if ("userType".equals(item.getFieldName())) userType = item.getString("UTF-8");
            } else {
                if ("aadhar".equals(item.getFieldName())) aadharFile = item;
                if ("pan".equals(item.getFieldName())) panFile = item;
            }
        }

        if (name == null || email == null || phone == null || userType == null ||
            aadharFile == null || panFile == null || aadharFile.getSize() == 0 || panFile.getSize() == 0) {
            response.sendRedirect("profile.jsp?error=missing_fields");
            return;
        }

        ServletContext ctx = request.getServletContext();

        String uploadPath = ctx.getRealPath("/uploads");

        if (uploadPath == null) {
            uploadPath = "C:/rental_uploads";
        }

        File dir = new File(uploadPath);
        if (!dir.exists()) dir.mkdirs();

        String aadharName = System.currentTimeMillis() + "_aadhar.pdf";
        String panName = System.currentTimeMillis() + "_pan.pdf";

        aadharFile.write(new File(dir, aadharName));
        panFile.write(new File(dir, panName));

        String prefix = "owner".equals(userType) ? "OWNER_" : "RENTER_";
        String userId = prefix + name.replaceAll("\\s+", "").toUpperCase() + "_" + System.currentTimeMillis();

        Connection con = DBConnection.getConnection();
        if (con == null) {
    throw new Exception("Database connection failed");
            }
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO USERS (ID, NAME, EMAIL, PHONE, USER_TYPE, AADHAR_PDF_PATH, PAN_PDF_PATH, CREATED_AT) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, CURRENT_TIMESTAMP)"
        );

        ps.setString(1, userId);
        ps.setString(2, name);
        ps.setString(3, email);
        ps.setString(4, phone);
        ps.setString(5, userType);
        ps.setString(6, aadharName);
        ps.setString(7, panName);

        ps.executeUpdate();
        ps.close();
        con.close();

        
            session.removeAttribute("otp");
session.removeAttribute("otpVerified");
session.removeAttribute("otpPhone");

        session.setAttribute("userId", userId);
        session.setAttribute("userType", userType);

                if ("admin".equals(userType)) {
             response.sendRedirect("admin.jsp");
         } else {
             response.sendRedirect("home.jsp");
         }

    } catch (Exception e) {
    e.printStackTrace();

    response.setContentType("text/plain");
    out.println("EXCEPTION CLASS: " + e.getClass().getName());
    out.println("MESSAGE: " + e.getMessage());
    return;
}

%>
