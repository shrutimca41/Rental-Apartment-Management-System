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

    String preferredCity = request.getParameter("preferredCity");
    String preferredBudget = request.getParameter("preferredBudget");

    Connection conU = null;
    PreparedStatement psU = null;

    try {
        conU = DBConnection.getConnection();
        psU = conU.prepareStatement(
            "UPDATE users SET preferred_city = ?, preferred_budget = ? WHERE id = ?"
        );
        psU.setString(1, preferredCity);
        psU.setString(2, preferredBudget);
        psU.setString(3, userId);
        psU.executeUpdate();
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (psU != null) try { psU.close(); } catch (Exception ignore) {}
        if (conU != null) try { conU.close(); } catch (Exception ignore) {}
    }

    response.sendRedirect("renterDashboard.jsp");
%>
