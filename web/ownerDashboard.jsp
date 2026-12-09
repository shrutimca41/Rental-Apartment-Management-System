<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, com.rental.util.DBConnection" %>
<%
    String userId = (String) session.getAttribute("userId");
    String userType = (String) session.getAttribute("userType");

    if (userId == null || !"owner".equals(userType)) {
        response.sendRedirect("login.jsp");
        return;
    }

    String action = request.getParameter("action");
    String apartmentId = request.getParameter("id");

    Connection conAction = null;
    PreparedStatement psAction = null;

    try {
        if ("delete".equals(action) && apartmentId != null) {
            conAction = DBConnection.getConnection();
            psAction = conAction.prepareStatement(
                "DELETE FROM apartments WHERE apartment_id=? AND user_id=?");
            psAction.setInt(1, Integer.parseInt(apartmentId));
            psAction.setString(2, userId);
            psAction.executeUpdate();
            response.sendRedirect("ownerDashboard.jsp");
            return;
        }

        if ("update".equals(action)) {
            conAction = DBConnection.getConnection();
            psAction = conAction.prepareStatement(
                "UPDATE apartments SET rent=?, deposit=?, city=?, status=? WHERE apartment_id=? AND user_id=?");
            psAction.setInt(1, Integer.parseInt(request.getParameter("rent")));
            psAction.setInt(2, Integer.parseInt(request.getParameter("deposit")));
            psAction.setString(3, request.getParameter("city"));
            psAction.setString(4, request.getParameter("status"));
            psAction.setInt(5, Integer.parseInt(request.getParameter("apartment_id")));
            psAction.setString(6, userId);
            psAction.executeUpdate();
            response.sendRedirect("ownerDashboard.jsp");
            return;
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (psAction != null) psAction.close();
        if (conAction != null) conAction.close();
    }
    
String requestAction = request.getParameter("requestAction");
String requestIdParam = request.getParameter("requestId");
String newStatus = request.getParameter("newStatus");

Connection conReqAction = null;
PreparedStatement psReqAction = null;

try {
    // existing delete / update code for apartments here...

    // ----- UPDATE REQUEST STATUS -----
    if ("updateRequestStatus".equals(requestAction) && requestIdParam != null && newStatus != null) {
        conReqAction = DBConnection.getConnection();
        psReqAction = conReqAction.prepareStatement(
            "UPDATE booking_requests SET status=? " +
            "WHERE request_id=? AND apartment_id IN " +
            " (SELECT apartment_id FROM apartments WHERE user_id=?)"
        );
        psReqAction.setString(1, newStatus);
        psReqAction.setInt(2, Integer.parseInt(requestIdParam));
        psReqAction.setString(3, userId);   // ensure this request belongs to this owner

        psReqAction.executeUpdate();
        response.sendRedirect("ownerDashboard.jsp");
        return;
    }

} catch (Exception e) {
    e.printStackTrace();
} finally {
    if (psReqAction != null) try { psReqAction.close(); } catch (Exception ignore) {}
    if (conReqAction != null) try { conReqAction.close(); } catch (Exception ignore) {}
}

%>

<!DOCTYPE html>
<html>
<head>
<title>Owner Dashboard | Apartment Rental System</title>
<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #f5fbff 0%, #dde9ff 40%, #fef6ff 100%);
        padding: 24px 16px;
        color: #1a202c;
    }

    .wrapper {
        max-width: 1100px;
        margin: 0 auto;
    }

    .top-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 16px;
        gap: 10px;
    }

    .top-title h2 {
        font-size: 1.5rem;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .top-title h2 span.icon {
        font-size: 1.6rem;
    }

    .top-title span.sub {
        font-size: 0.9rem;
        color: #4a5568;
    }

    .owner-tag {
        padding: 6px 14px;
        border-radius: 999px;
        background: #ebf4ff;
        font-size: 0.8rem;
        color: #4c51bf;
        font-weight: 600;
        white-space: nowrap;
    }

    .back-link {
        margin-top: 6px;
        display: inline-flex;
        align-items: center;
        gap: 6px;
        font-size: 0.82rem;
        color: #4f46e5;
        text-decoration: none;
    }

    .back-link:hover {
        text-decoration: underline;
    }

    .card {
        background: #ffffff;
        border-radius: 22px;
        padding: 18px 18px 20px;
        box-shadow: 0 18px 40px rgba(15, 23, 42, 0.12);
        border: 1px solid #e2e8f0;
        margin-top: 12px;
    }

    /* EDIT FORM */
    .edit-section {
        margin-bottom: 18px;
        padding-bottom: 14px;
        border-bottom: 1px dashed #e2e8f0;
    }

    .edit-section h3 {
        font-size: 1.1rem;
        margin-bottom: 8px;
        color: #2d3748;
    }

    .edit-grid {
        display: flex;
        flex-wrap: wrap;
        gap: 10px 14px;
        align-items: flex-end;
    }

    .edit-field {
        display: flex;
        flex-direction: column;
        gap: 4px;
    }

    .edit-field label {
        font-size: 0.82rem;
        font-weight: 600;
        color: #4a5568;
    }

    .edit-field input,
    .edit-field select {
        padding: 7px 9px;
        border-radius: 9px;
        border: 1px solid #cbd5e0;
        font-size: 0.85rem;
        background: #f7fafc;
        outline: none;
        min-width: 140px;
        transition: border-color 0.16s ease, box-shadow 0.16s ease, background 0.16s ease;
    }

    .edit-field input:focus,
    .edit-field select:focus {
        border-color: #4f46e5;
        box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.45);
        background: #ffffff;
    }

    .btn {
        padding: 8px 15px;
        border-radius: 999px;
        border: none;
        font-size: 0.86rem;
        font-weight: 600;
        cursor: pointer;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 6px;
        text-decoration: none;
        transition: transform 0.12s ease, box-shadow 0.12s ease, filter 0.12s ease;
    }

    .btn.primary {
        background: linear-gradient(135deg, #4f46e5, #7c3aed);
        color: #f7fafc;
        box-shadow: 0 10px 24px rgba(88, 80, 236, 0.4);
    }

    .btn.danger {
        background: linear-gradient(135deg, #f56565, #e53e3e);
        color: #fff5f5;
        box-shadow: 0 10px 24px rgba(229, 62, 62, 0.45);
    }

    .btn.ghost {
        background: #ffffff;
        color: #4a5568;
        border: 1px solid #e2e8f0;
        box-shadow: none;
    }

    .btn:hover {
        transform: translateY(-1px);
        filter: brightness(1.03);
    }

    .btn.primary:hover,
    .btn.danger:hover {
        box-shadow: 0 14px 30px rgba(15, 23, 42, 0.32);
    }

    /* TABLE */
    .table-wrapper {
        overflow-x: auto;
        border-radius: 16px;
        border: 1px solid #e2e8f0;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background: #ffffff;
        font-size: 0.85rem;
    }

    thead {
        background: #f7fafc;
    }

    th,
    td {
        padding: 10px 12px;
        border-bottom: 1px solid #edf2f7;
        text-align: left;
        white-space: nowrap;
    }

    th {
        font-weight: 600;
        color: #4a5568;
        font-size: 0.8rem;
    }

    tbody tr:nth-child(even) {
        background: #fafcff;
    }

    tbody tr:last-child td {
        border-bottom: none;
    }

    tbody tr:hover {
        background: #f0f4ff;
    }

    .badge-status {
        padding: 4px 10px;
        border-radius: 999px;
        font-size: 0.75rem;
        font-weight: 600;
        display: inline-block;
    }

    .badge-status.Available {
        background: #c6f6d5;
        color: #22543d;
    }

    .badge-status.Booked {
        background: #fed7d7;
        color: #742a2a;
    }

    .badge-status.Maintenance {
        background: #fefcbf;
        color: #744210;
    }

    .actions-cell {
        display: flex;
        flex-wrap: wrap;
        gap: 6px;
    }

    .actions-cell a {
        padding: 5px 10px;
        border-radius: 999px;
        font-size: 0.78rem;
        font-weight: 600;
        text-decoration: none;
        color: #ffffff;
    }

    .actions-cell a.edit {
        background: #22c55e;
    }

    .actions-cell a.delete {
        background: #f97373;
    }

    .actions-cell a:hover {
        opacity: 0.9;
    }

    @media (max-width: 720px) {
        .top-row {
            flex-direction: column;
            align-items: flex-start;
        }
        .edit-grid {
            flex-direction: column;
            align-items: flex-start;
        }
    }
    
    .badge-status.Pending {
    background: #fefcbf;
    color: #744210;
}
.badge-status.Approved {
    background: #c6f6d5;
    color: #22543d;
}
.badge-status.Rejected {
    background: #fed7d7;
    color: #742a2a;
}

</style>
</head>

<body>
<div class="wrapper">
    <div class="top-row">
        <div class="top-title">
            <h2><span class="icon">📊</span> My apartments</h2>
            <span class="sub">View, edit or remove your listed properties.</span>
            <a href="home.jsp" class="back-link">← Back to home</a>
        </div>
        <div class="owner-tag">
            Owner ID: <%= userId %>
        </div>
    </div>

    <div class="card">

<%
    if ("edit".equals(action) && apartmentId != null) {
        Connection conEdit = DBConnection.getConnection();
        PreparedStatement psEdit = conEdit.prepareStatement(
            "SELECT * FROM apartments WHERE apartment_id=? AND user_id=?");
        psEdit.setInt(1, Integer.parseInt(apartmentId));
        psEdit.setString(2, userId);
        ResultSet rsEdit = psEdit.executeQuery();

        if (rsEdit.next()) {
%>
        <div class="edit-section">
            <h3>Edit apartment #<%= rsEdit.getInt("apartment_id") %></h3>
            <form method="post" action="ownerDashboard.jsp">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="apartment_id" value="<%= rsEdit.getInt("apartment_id") %>">

                <div class="edit-grid">
                    <div class="edit-field">
                        <label>Rent (&#8377;)</label>
                        <input type="text" name="rent" value="<%= rsEdit.getInt("rent") %>" required>
                    </div>
                    <div class="edit-field">
                        <label>Deposit (&#8377;)</label>
                        <input type="text" name="deposit" value="<%= rsEdit.getInt("deposit") %>" required>
                    </div>
                    <div class="edit-field">
                        <label>City</label>
                        <input type="text" name="city" value="<%= rsEdit.getString("city") %>" required>
                    </div>
                    <div class="edit-field">
                        <label>Status</label>
                        <select name="status">
                            <option <%= "Available".equals(rsEdit.getString("status")) ? "selected" : "" %>>Available</option>
                            <option <%= "Booked".equals(rsEdit.getString("status")) ? "selected" : "" %>>Booked</option>
                            <option <%= "Maintenance".equals(rsEdit.getString("status")) ? "selected" : "" %>>Maintenance</option>
                        </select>
                    </div>
                    <div class="edit-field">
                        <button type="submit" class="btn primary">Update</button>
                    </div>
                    <div class="edit-field">
                        <a href="ownerDashboard.jsp" class="btn ghost">Cancel</a>
                    </div>
                </div>
            </form>
        </div>
<%
        }
        rsEdit.close();
        psEdit.close();
        conEdit.close();
    }
%>

        <div class="table-wrapper">
            <table>
                <tr>
                    <th>Apartment ID</th>
                    <th>Rent (&#8377;)</th>
                    <th>Deposit (&#8377;)</th>
                    <th>City</th>
                    <th>Status</th>
                    <th>Views</th>
                    <th>Actions</th>
                </tr>

<%
    Connection con = DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM apartments WHERE user_id=?");
    ps.setString(1, userId);
    ResultSet rs = ps.executeQuery();

    while (rs.next()) {
        String status = rs.getString("status");
%>
                <tr>
                    <td><%= rs.getInt("apartment_id") %></td>
                    <td><%= rs.getInt("rent") %></td>
                    <td><%= rs.getInt("deposit") %></td>
                    <td><%= rs.getString("city") %></td>
                    <td>
                        <span class="badge-status <%= status %>"><%= status %></span>
                    </td>
                    <td><%= rs.getInt("views") %></td>
                    <td>
                        <div class="actions-cell">
                            <a href="ownerDashboard.jsp?action=edit&id=<%= rs.getInt("apartment_id") %>" class="edit">Edit</a>
                            <a href="ownerDashboard.jsp?action=delete&id=<%= rs.getInt("apartment_id") %>"
                               onclick="return confirm('Delete apartment?')" class="delete">Delete</a>
                        </div>
                    </td>
                </tr>
<%
    }
    rs.close();
    ps.close();
    con.close();
%>
            </table>
            
            
                    </div> <!-- end of .table-wrapper for apartments -->

        <!-- Requests for my apartments -->
        <div style="margin-top:20px;">
            <h3 style="font-size:1.1rem;margin-bottom:8px;color:#2d3748;">
                Requests for my apartments
            </h3>
            <div style="font-size:0.85rem;color:#718096;margin-bottom:8px;">
                Visit / interest requests sent by renters for your listed properties.
            </div>

            <div class="table-wrapper">
                <table>
                    <tr>
                        <th>Request ID</th>
                        <th>Apartment ID</th>
                        <th>Renter</th>
                        <th>Preferred date</th>
                        <th>Message</th>
                        <th>Status</th>
                    </tr>

<%
    Connection conReq = null;
    PreparedStatement psReq = null;
    ResultSet rsReq = null;

    try {
        conReq = DBConnection.getConnection();
        // join booking_requests with apartments and users (renter)
        String sqlReq =
            "SELECT br.request_id, br.apartment_id, br.preferred_date, br.message, " +
            "       br.status,  " +
            "       u.name AS renter_name, u.phone AS renter_phone " +
            "FROM booking_requests br " +
            "JOIN apartments a ON br.apartment_id = a.apartment_id " +
            "JOIN users u ON br.renter_id = u.id " +
            "WHERE a.user_id = ? " ;

        psReq = conReq.prepareStatement(sqlReq);
        psReq.setString(1, userId); // owner id
        rsReq = psReq.executeQuery();

        boolean anyReq = false;
        while (rsReq.next()) {
            anyReq = true;
%>
                    <tr>
                        <td><%= rsReq.getInt("request_id") %></td>
                        <td><%= rsReq.getInt("apartment_id") %></td>
                        <td>
                            <b><%= rsReq.getString("renter_name") %></b><br>
                            <span style="font-size:0.8rem;color:#718096;">
                                <%= rsReq.getString("renter_phone") %>
                            </span>
                        </td>
                        <td><%= rsReq.getDate("preferred_date") %></td>
                        <td style="max-width:260px;white-space:normal;">
                            <%= rsReq.getString("message") %>
                        </td>
                       <td>
                <span class="badge-status <%= rsReq.getString("status") %>">
                    <%= rsReq.getString("status") %>
                </span>
                <br>
                <form method="post" action="ownerDashboard.jsp" style="margin-top:6px; display:flex; gap:4px;">
                    <input type="hidden" name="requestAction" value="updateRequestStatus">
                    <input type="hidden" name="requestId" value="<%= rsReq.getInt("request_id") %>">

                    <button type="submit" name="newStatus" value="Approved"
                            class="btn" style="padding:4px 8px;font-size:0.75rem;background:#16a34a;color:#fff;">
                        Approve
                    </button>
                    <button type="submit" name="newStatus" value="Rejected"
                            class="btn" style="padding:4px 8px;font-size:0.75rem;background:#ef4444;color:#fff;">
                        Reject
                    </button>
                </form>
            </td>

                    </tr>
<%
        }
        if (!anyReq) {
%>
                    <tr>
                        <td colspan="7" style="text-align:center;font-size:0.85rem;color:#718096;">
                            No requests yet for your apartments.
                        </td>
                    </tr>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
%>
                    <tr>
                        <td colspan="7" style="text-align:center;color:#e53e3e;font-size:0.85rem;">
                            Error loading requests.
                        </td>
                    </tr>
<%
    } finally {
        if (rsReq != null) try { rsReq.close(); } catch (Exception ignore) {}
        if (psReq != null) try { psReq.close(); } catch (Exception ignore) {}
        if (conReq != null) try { conReq.close(); } catch (Exception ignore) {}
    }
%>
                </table>
            </div>
        </div> <!-- end requests section -->

        </div>

    </div>

</body>
</html>
