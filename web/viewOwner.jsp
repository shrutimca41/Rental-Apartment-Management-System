<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.rental.util.DBConnection" %>

<%
    HttpSession s = request.getSession(false);
    if (s == null || !"admin".equals(s.getAttribute("userType"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    String ownerId = request.getParameter("ownerId");
    if (ownerId == null) {
        response.sendRedirect("admin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Owner Details | Admin</title>

<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #f5fbff 0%, #dde9ff 40%, #fef6ff 100%);
        min-height: 100vh;
        margin: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 24px 16px;
        color: #1a202c;
    }

    .wrapper {
        width: 100%;
        max-width: 520px;
    }

    .container {
        background: #ffffff;
        padding: 24px 24px 20px;
        border-radius: 22px;
        box-shadow: 0 22px 48px rgba(15, 23, 42, 0.18);
        border: 1px solid #e2e8f0;
    }

    .header {
        text-align: center;
        margin-bottom: 16px;
    }

    .header h2 {
        font-size: 1.5rem;
        color: #2d3748;
        display: inline-flex;
        align-items: center;
        gap: 8px;
    }

    .header h2 span.icon {
        font-size: 1.7rem;
    }

    .header p {
        margin-top: 4px;
        font-size: 0.86rem;
        color: #718096;
    }

    .badge-id {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 6px 12px;
        border-radius: 999px;
        background: #ebf4ff;
        color: #4c51bf;
        font-size: 0.8rem;
        font-weight: 600;
        margin-top: 10px;
    }

    .info-list {
        margin-top: 14px;
        display: grid;
        row-gap: 10px;
    }

    .info-row {
        display: flex;
        justify-content: space-between;
        gap: 10px;
        font-size: 0.9rem;
    }

    .label {
        font-weight: 600;
        color: #4a5568;
    }

    .value {
        text-align: right;
        color: #2d3748;
        word-break: break-word;
    }

    .role-pill {
        display: inline-flex;
        align-items: center;
        gap: 4px;
        padding: 4px 10px;
        border-radius: 999px;
        background: #c6f6d5;
        color: #22543d;
        font-size: 0.78rem;
        font-weight: 600;
    }

    .footer-actions {
        margin-top: 18px;
        display: flex;
        justify-content: space-between;
        gap: 10px;
        flex-wrap: wrap;
    }

    .btn {
        flex: 1;
        min-width: 140px;
        padding: 10px 14px;
        border-radius: 999px;
        border: none;
        text-decoration: none;
        font-size: 0.86rem;
        font-weight: 600;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 6px;
        cursor: pointer;
        transition: transform 0.12s ease, box-shadow 0.12s ease, filter 0.12s ease;
    }

    .btn.back {
        background: #ffffff;
        color: #4a5568;
        border: 1px solid #e2e8f0;
        box-shadow: none;
    }

    .btn.primary {
        background: linear-gradient(135deg, #4f46e5, #7c3aed);
        color: #f7fafc;
        box-shadow: 0 14px 30px rgba(88, 80, 236, 0.4);
    }

    .btn:hover {
        transform: translateY(-1px);
        filter: brightness(1.03);
    }

    .btn.primary:hover {
        box-shadow: 0 18px 36px rgba(15, 23, 42, 0.34);
    }

    @media (max-width: 480px) {
        body {
            padding: 18px 10px;
        }
        .container {
            border-radius: 18px;
            padding: 20px 18px 18px;
        }
    }
</style>
</head>

<body>

<div class="wrapper">
    <div class="container">
        <div class="header">
            <h2><span class="icon">👤</span> Owner details</h2>
            <p>Admin view of the selected property owner.</p>
<%
    Connection con = DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement(
        "SELECT name, email, phone, user_type, aadhar_pdf_path, pan_pdf_path " +
        "FROM users WHERE id = ?"
    );
    ps.setString(1, ownerId);

    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
%>
            <div class="badge-id">
                ID: <%= ownerId %>
            </div>
        </div>

        <div class="info-list">
            <div class="info-row">
                <span class="label">Name</span>
                <span class="value"><%= rs.getString("name") %></span>
            </div>
            <div class="info-row">
                <span class="label">Email</span>
                <span class="value"><%= rs.getString("email") %></span>
            </div>
            <div class="info-row">
                <span class="label">Phone</span>
                <span class="value"><%= rs.getString("phone") %></span>
            </div>
            <div class="info-row">
                <span class="label">User type</span>
                <span class="value">
                    <span class="role-pill"><%= rs.getString("user_type") %></span>
                </span>
            </div>
        </div>

<%
    } else {
%>
        </div>
        <p style="margin-top:10px;font-size:0.9rem;color:#e53e3e;">Owner not found.</p>
<%
    }

    rs.close();
    ps.close();
    con.close();
%>

        <div class="footer-actions">
            <a href="admin.jsp" class="btn back">← Back to admin dashboard</a>
            <a href="home.jsp" class="btn primary">Go to main site</a>
        </div>
    </div>


</body>
</html>
