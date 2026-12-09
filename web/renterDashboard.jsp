<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, com.rental.util.DBConnection" %>

<%
    String userId = (String) session.getAttribute("userId");
    String userType = (String) session.getAttribute("userType");

    if (userId == null || !"renter".equals(userType)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Renter Dashboard | Apartment Rental System</title>
<style>
    * { box-sizing: border-box; margin: 0; padding: 0; }

    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #f5fbff 0%, #dde9ff 40%, #fef6ff 100%);
        padding: 24px 16px;
        color: #1a202c;
    }

    .wrapper { max-width: 1000px; margin: 0 auto; }

    .top-row {
        display:flex; justify-content:space-between; align-items:center;
        margin-bottom:16px; gap:10px;
    }

    .top-title h2 {
        font-size:1.5rem;
        display:flex; align-items:center; gap:8px;
    }

    .top-title h2 span.icon { font-size:1.6rem; }

    .top-title span.sub {
        font-size:0.9rem; color:#4a5568;
    }

    .renter-tag {
        padding:6px 14px; border-radius:999px;
        background:#ebf4ff; font-size:0.8rem;
        color:#4c51bf; font-weight:600;
        white-space:nowrap;
    }

    .back-link {
        margin-top:6px; display:inline-flex; align-items:center; gap:6px;
        font-size:0.82rem; color:#4f46e5; text-decoration:none;
    }
    .back-link:hover { text-decoration:underline; }

    .card {
        background:#ffffff; border-radius:20px;
        padding:18px 18px 20px;
        box-shadow:0 18px 40px rgba(15,23,42,0.12);
        border:1px solid #e2e8f0;
    }

    .table-wrapper {
        margin-top:8px;
        overflow-x:auto;
        border-radius:14px;
        border:1px solid #e2e8f0;
    }

    table {
        width:100%; border-collapse:collapse;
        background:#ffffff; font-size:0.85rem;
    }

    th, td {
        padding:10px 12px;
        border-bottom:1px solid #edf2f7;
        text-align:left; white-space:nowrap;
    }

    th {
        background:#f7fafc;
        font-weight:600; color:#4a5568;
        font-size:0.8rem;
    }

    tbody tr:nth-child(even) { background:#fafcff; }
    tbody tr:last-child td { border-bottom:none; }
    tbody tr:hover { background:#f0f4ff; }

    .badge-status {
        padding:4px 10px;
        border-radius:999px;
        font-size:0.75rem;
        font-weight:600;
        display:inline-block;
    }

    .badge-status.Pending {
        background:#fefcbf; color:#744210;
    }
    .badge-status.Approved {
        background:#c6f6d5; color:#22543d;
    }
    .badge-status.Rejected {
        background:#fed7d7; color:#742a2a;
    }

    @media (max-width:720px) {
        .top-row { flex-direction:column; align-items:flex-start; }
    }
</style>
</head>
<body>
    <%
    // after you checked userType == "renter"
    String prefCity = "";
    String prefBudget = "";

    Connection conProfile = null;
    PreparedStatement psProfile = null;
    ResultSet rsProfile = null;

    try {
        conProfile = DBConnection.getConnection();
        psProfile = conProfile.prepareStatement(
            "SELECT name, email, phone, preferred_city, preferred_budget " +
            "FROM users WHERE id = ?"
        );
        psProfile.setString(1, userId);
        rsProfile = psProfile.executeQuery();
        if (rsProfile.next()) {
            request.setAttribute("renterName", rsProfile.getString("name"));
            request.setAttribute("renterEmail", rsProfile.getString("email"));
            request.setAttribute("renterPhone", rsProfile.getString("phone"));
            prefCity = rsProfile.getString("preferred_city");
            prefBudget = rsProfile.getString("preferred_budget");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rsProfile != null) try { rsProfile.close(); } catch (Exception ignore) {}
        if (psProfile != null) try { psProfile.close(); } catch (Exception ignore) {}
        if (conProfile != null) try { conProfile.close(); } catch (Exception ignore) {}
    }
%>

<div class="wrapper">
    <div class="top-row">
        <div class="top-title">
            <h2><span class="icon">📋</span> My requests</h2>
            <span class="sub">Track your visit / interest requests for apartments.</span>
            <a href="home.jsp" class="back-link">← Back to home</a>
        </div>
        <div class="renter-tag">
            Renter ID: <%= userId %>
        </div>
    </div>
    <!-- Profile & preferences -->
    <div class="card" style="margin-bottom:16px;">
        <h3 style="font-size:1.05rem;margin-bottom:6px;color:#2d3748;">
            Profile & preferences
        </h3>
        <div style="font-size:0.85rem;color:#4a5568;margin-bottom:8px;">
            Name: <b><%= (String)request.getAttribute("renterName") %></b><br>
            Email: <%= (String)request.getAttribute("renterEmail") %><br>
            Phone: <%= (String)request.getAttribute("renterPhone") %>
        </div>

        <form method="post" action="updatePreferences.jsp"
              style="display:flex;flex-wrap:wrap;gap:10px 16px;align-items:flex-end;">
            <div style="display:flex;flex-direction:column;gap:4px;">
                <label style="font-size:0.8rem;font-weight:600;color:#4a5568;">Preferred city</label>
                <input type="text" name="preferredCity"
                       value="<%= prefCity == null ? "" : prefCity %>"
                       style="padding:7px 9px;border-radius:9px;border:1px solid #cbd5e0;
                              font-size:0.85rem;background:#f7fafc;">
            </div>

            <div style="display:flex;flex-direction:column;gap:4px;">
                <label style="font-size:0.8rem;font-weight:600;color:#4a5568;">Preferred budget range</label>
                <input type="text" name="preferredBudget"
                       placeholder="e.g. 5000 - 8000"
                       value="<%= prefBudget == null ? "" : prefBudget %>"
                       style="padding:7px 9px;border-radius:9px;border:1px solid #cbd5e0;
                              font-size:0.85rem;background:#f7fafc;">
            </div>

            <div>
                <button type="submit"
                        style="padding:8px 14px;border-radius:999px;border:none;
                               background:linear-gradient(135deg,#4f46e5,#7c3aed);
                               color:#f7fafc;font-size:0.85rem;font-weight:600;cursor:pointer;">
                    Save preferences
                </button>
            </div>
        </form>
    </div>

    <div class="card">
        <h3 style="font-size:1.05rem;margin-bottom:8px;color:#2d3748;">
            Requests history
        </h3>
        <div class="table-wrapper">
            <table>
                <tr>
                    <th>Request ID</th>
                    <th>Apartment ID</th>
                    <th>City</th>
                    <th>Owner</th>
                    <th>Preferred date</th>
                    <th>Message</th>
                    <th>Status</th>
                </tr>
<%
    Connection conR = null;
    PreparedStatement psR = null;
    ResultSet rsR = null;
    try {
        conR = DBConnection.getConnection();
        // show all requests made by this renter, join to get basic apartment/owner info
        String sqlR =
            "SELECT br.request_id, br.apartment_id, br.preferred_date, br.message, br.status, " +
            "       a.city, u.name AS owner_name " +
            "FROM booking_requests br " +
            "JOIN apartments a ON br.apartment_id = a.apartment_id " +
            "JOIN users u ON a.user_id = u.id " +
            "WHERE br.renter_id = ? " +
            "ORDER BY br.request_id DESC";

        psR = conR.prepareStatement(sqlR);
        psR.setString(1, userId);
        rsR = psR.executeQuery();

        boolean any = false;
        while (rsR.next()) {
            any = true;
            String st = rsR.getString("status");
%>
                <tr>
                    <td><%= rsR.getInt("request_id") %></td>
                    <td><%= rsR.getInt("apartment_id") %></td>
                    <td><%= rsR.getString("city") %></td>
                    <td><%= rsR.getString("owner_name") %></td>
                    <td><%= rsR.getDate("preferred_date") %></td>
                    <td style="max-width:240px;white-space:normal;">
                        <%= rsR.getString("message") %>
                    </td>
                    <td>
                        <span class="badge-status <%= st %>"><%= st %></span>
                    </td>
                </tr>
<%
        }
        if (!any) {
%>
                <tr>
                    <td colspan="7" style="text-align:center;font-size:0.85rem;color:#718096;">
                        You have not sent any requests yet.
                    </td>
                </tr>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
%>
                <tr>
                    <td colspan="7" style="text-align:center;font-size:0.85rem;color:#e53e3e;">
                        Error loading your requests.
                    </td>
                </tr>
<%
    } finally {
        if (rsR != null) try { rsR.close(); } catch (Exception ignore) {}
        if (psR != null) try { psR.close(); } catch (Exception ignore) {}
        if (conR != null) try { conR.close(); } catch (Exception ignore) {}
    }
%>
            </table>
        </div>
    </div>
</div>
                <div class="card" style="margin-top:18px;">
        <h3 style="font-size:1.05rem;margin-bottom:8px;color:#2d3748;">
            Saved apartments
        </h3>
        <div class="table-wrapper">
            <table>
                <tr>
                    <th>Apartment ID</th>
                    <th>City</th>
                    <th>Area</th>
                    <th>Rent (₹)</th>
                    <th>Owner</th>
                </tr>
<%
    Connection conS = null;
    PreparedStatement psS = null;
    ResultSet rsS = null;
    try {
        conS = DBConnection.getConnection();
        String sqlS =
            "SELECT sa.apartment_id, a.city, a.area, a.rent, u.name AS owner_name " +
            "FROM saved_apartments sa " +
            "JOIN apartments a ON sa.apartment_id = a.apartment_id " +
            "JOIN users u ON a.user_id = u.id " +
            "WHERE sa.renter_id = ? " +
            "ORDER BY sa.id DESC";
        psS = conS.prepareStatement(sqlS);
        psS.setString(1, userId);
        rsS = psS.executeQuery();

        boolean anySaved = false;
        while (rsS.next()) {
            anySaved = true;
%>
                <tr>
                    <td><%= rsS.getInt("apartment_id") %></td>
                    <td><%= rsS.getString("city") %></td>
                    <td><%= rsS.getString("area") %></td>
                    <td><%= rsS.getInt("rent") %></td>
                    <td><%= rsS.getString("owner_name") %></td>
                </tr>
<%
        }
        if (!anySaved) {
%>
                <tr>
                    <td colspan="5" style="text-align:center;font-size:0.85rem;color:#718096;">
                        You have not saved any apartments yet.
                    </td>
                </tr>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
%>
                <tr>
                    <td colspan="5" style="text-align:center;font-size:0.85rem;color:#e53e3e;">
                        Error loading saved apartments.
                    </td>
                </tr>
<%
    } finally {
        if (rsS != null) try { rsS.close(); } catch (Exception ignore) {}
        if (psS != null) try { psS.close(); } catch (Exception ignore) {}
        if (conS != null) try { conS.close(); } catch (Exception ignore) {}
    }
%>
            </table>
        </div>
    </div>

</body>
</html>
