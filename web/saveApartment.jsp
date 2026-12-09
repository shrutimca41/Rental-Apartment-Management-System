<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, com.rental.util.DBConnection" %>
<%
    HttpSession s = request.getSession(false);
    String userId = (s != null) ? (String)s.getAttribute("userId") : null;
    String userType = (s != null) ? (String)s.getAttribute("userType") : null;

    if (userId == null || !"renter".equals(userType)) {
        response.sendRedirect("login.jsp");
        return;
    }

    String apartmentIdParam = request.getParameter("apartmentId");

    if (apartmentIdParam != null) {
        Connection conFav = null;
        PreparedStatement psFav = null;
        try {
            conFav = DBConnection.getConnection();

            // avoid duplicates (optional)
            psFav = conFav.prepareStatement(
                "INSERT INTO saved_apartments (renter_id, apartment_id) " +
                "SELECT ?, ? FROM SYSIBM.SYSDUMMY1 " +
                "WHERE NOT EXISTS (" +
                "  SELECT 1 FROM saved_apartments WHERE renter_id = ? AND apartment_id = ?" +
                ")"
            );
            psFav.setString(1, userId);
            psFav.setInt(2, Integer.parseInt(apartmentIdParam));
            psFav.setString(3, userId);
            psFav.setInt(4, Integer.parseInt(apartmentIdParam));

            psFav.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (psFav != null) try { psFav.close(); } catch (Exception ignore) {}
            if (conFav != null) try { conFav.close(); } catch (Exception ignore) {}
        }
    }

    response.sendRedirect("home.jsp");
%>
