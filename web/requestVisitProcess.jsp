<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.rental.util.DBConnection" %>

<%
    // Only renters should be able to request
    HttpSession sess = request.getSession(false);
    String userId = (sess != null) ? (String) sess.getAttribute("userId") : null;
    String userType = (sess != null) ? (String) sess.getAttribute("userType") : null;

    if (userId == null || !"renter".equals(userType)) {
        response.sendRedirect("login.jsp");
        return;
    }

    String apartmentIdParam = request.getParameter("apartmentId");
    String preferredDate = request.getParameter("preferredDate");
    String message = request.getParameter("message");

    boolean success = false;

    if (apartmentIdParam != null && preferredDate != null && !preferredDate.isEmpty()) {
        Connection conReq = null;
        PreparedStatement psReq = null;

        try {
            conReq = DBConnection.getConnection();
            psReq = conReq.prepareStatement(
                "INSERT INTO booking_requests (apartment_id, renter_id, message, preferred_date, status) " +
                "VALUES (?, ?, ?, ?, 'Pending')"
            );

            psReq.setInt(1, Integer.parseInt(apartmentIdParam));
            psReq.setString(2, userId);
            psReq.setString(3, message != null ? message : "");
            psReq.setDate(4, java.sql.Date.valueOf(preferredDate));

            int rows = psReq.executeUpdate();
            success = (rows > 0);

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (psReq != null) try { psReq.close(); } catch (Exception ignore) {}
            if (conReq != null) try { conReq.close(); } catch (Exception ignore) {}
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Request Status</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #f5fbff 0%, #dde9ff 40%, #fef6ff 100%);
        min-height: 100vh;
        margin: 0;
        display:flex;
        align-items:center;
        justify-content:center;
    }
    .card {
        background:#ffffff;
        border-radius:18px;
        padding:24px 24px 20px;
        box-shadow:0 20px 40px rgba(15,23,42,0.18);
        text-align:center;
        max-width:380px;
        width:100%;
    }
    .card h2 {
        margin:0 0 8px;
        font-size:1.3rem;
        color:#2d3748;
    }
    .card p {
        font-size:0.9rem;
        color:#4a5568;
        margin-bottom:16px;
    }
    .btn {
        display:inline-block;
        padding:9px 16px;
        border-radius:999px;
        border:none;
        text-decoration:none;
        background:linear-gradient(135deg,#4f46e5,#7c3aed);
        color:#f7fafc;
        font-size:0.9rem;
        font-weight:600;
        box-shadow:0 12px 28px rgba(88,80,236,0.45);
    }
</style>
</head>
<body>
<div class="card">
    <%
        if (success) {
    %>
        <h2>Request sent ✅</h2>
        <p>Your visit request has been sent to the owner. You will be contacted soon.</p>
    <%
        } else {
    %>
        <h2>Something went wrong</h2>
        <p>Could not send your request. Please try again after some time.</p>
    <%
        }
    %>
    <a href="home.jsp" class="btn">Back to listings</a>
</div>
</body>
</html>
