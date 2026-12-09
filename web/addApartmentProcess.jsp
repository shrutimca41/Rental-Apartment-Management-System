<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.io.*, java.util.*, java.math.BigDecimal" %>
<%@ page import="org.apache.commons.fileupload.*, org.apache.commons.fileupload.disk.*, org.apache.commons.fileupload.servlet.*" %>
<%@ page import="com.rental.util.DBConnection" %>

<%
    if (!ServletFileUpload.isMultipartContent(request)) {
        response.sendRedirect("addApartment.jsp?error=invalid_form");
        return;
    }

    String userId = null, ownerName = null;
    String address = null, pincode = null, area = null, city = null, state = null;
    String rent = null, deposit = null, contact = null, documents = null;
    FileItem photo1File = null, photo2File = null;

    try {
        DiskFileItemFactory factory = new DiskFileItemFactory();
        ServletFileUpload upload = new ServletFileUpload(factory);
        upload.setSizeMax(10 * 1024 * 1024);

        List items = upload.parseRequest(request);

        for (Iterator it = items.iterator(); it.hasNext();) {
            FileItem item = (FileItem) it.next();

            if (item.isFormField()) {
                String field = item.getFieldName();
                String value = item.getString("UTF-8");

                if ("userId".equals(field)) {
                    userId = value;
                } else if ("ownerName".equals(field)) {
                    ownerName = value;
                } else if ("address".equals(field)) {
                    address = value;
                } else if ("pincode".equals(field)) {
                    pincode = value;
                } else if ("area".equals(field)) {
                    area = value;
                } else if ("city".equals(field)) {
                    city = value;
                } else if ("state".equals(field)) {
                    state = value;
                } else if ("rent".equals(field)) {
                    rent = value;
                } else if ("deposit".equals(field)) {
                    deposit = value;
                } else if ("contact".equals(field)) {
                    contact = value;
                } else if ("documents".equals(field)) {
                    documents = value;
                }
            } else {
                if ("photo1".equals(item.getFieldName())) {
                    photo1File = item;
                } else if ("photo2".equals(item.getFieldName())) {
                    photo2File = item;
                }
            }
        }

        if (userId == null || !userId.startsWith("OWNER_")) {
            response.sendRedirect("addApartment.jsp?error=invalid_owner");
            return;
        }

        String uploadPath = application.getRealPath("/uploads/apartments");


        File dir = new File(uploadPath);
        if (!dir.exists()) dir.mkdirs();

        String photo1Name = System.currentTimeMillis() + "_1.jpg";
        String photo2Name = System.currentTimeMillis() + "_2.jpg";

        photo1File.write(new File(dir, photo1Name));
        photo2File.write(new File(dir, photo2Name));

        String photo1Db = "/uploads/apartments/" + photo1Name;
        String photo2Db = "/uploads/apartments/" + photo2Name;

        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement(
            "INSERT INTO apartments (user_id, owner_name, address, pincode, area, city, state, photo1, photo2, rent, deposit, contact, documents) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"
        );

        ps.setString(1, userId);
        ps.setString(2, ownerName);
        ps.setString(3, address);
        ps.setString(4, pincode);
        ps.setString(5, area);
        ps.setString(6, city);
        ps.setString(7, state);
        ps.setString(8, photo1Db);
        ps.setString(9, photo2Db);
        ps.setBigDecimal(10, new BigDecimal(rent));
        ps.setBigDecimal(11, new BigDecimal(deposit));
        ps.setString(12, contact);
        ps.setString(13, documents);

        ps.executeUpdate();
        ps.close();
        conn.close();

        response.sendRedirect("home.jsp?success=apartment_added");

    } catch (Exception e) {
        e.printStackTrace();
        out.println("ERROR: " + e.getMessage());
    }
%>
