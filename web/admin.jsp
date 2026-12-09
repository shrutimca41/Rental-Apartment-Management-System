<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, com.rental.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | Apartment Rental System</title>

<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        margin: 0;
        font-family: 'Segoe UI', Arial, sans-serif;
        background: linear-gradient(135deg, #f5fbff 0%, #dde9ff 40%, #fef6ff 100%);
        min-height: 100vh;
        color: #1a202c;
    }

    /* Header */
    .header {
        background: #1f2933;
        color: #fff;
        padding: 16px 32px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 10px 28px rgba(15, 23, 42, 0.4);
        position: sticky;
        top: 0;
        z-index: 20;
    }

    .header-title {
        display: flex;
        flex-direction: column;
        gap: 4px;
    }

    .header-title h1 {
        margin: 0;
        font-size: 1.4rem;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .header-title h1 span.icon {
        font-size: 1.6rem;
    }

    .header-title span.sub {
        font-size: 0.85rem;
        color: #cbd5f5;
    }

    .header a.logout {
        color: white;
        text-decoration: none;
        background: linear-gradient(135deg, #f56565, #e53e3e);
        padding: 8px 16px;
        border-radius: 999px;
        font-weight: 600;
        font-size: 0.85rem;
        box-shadow: 0 10px 24px rgba(229, 62, 62, 0.5);
        transition: transform 0.12s ease, box-shadow 0.12s ease, filter 0.12s ease;
    }

    .header a.logout:hover {
        transform: translateY(-1px);
        filter: brightness(1.05);
        box-shadow: 0 14px 30px rgba(229, 62, 62, 0.65);
    }

    /* Layout */
    .page {
        max-width: 1200px;
        margin: 24px auto 40px;
        padding: 0 16px;
    }

    h2.section-title {
        margin: 0 0 10px;
        color: #2d3748;
        font-size: 1.2rem;
    }

    /* Stats cards */
    .stats {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 18px;
        margin-bottom: 22px;
    }

    .stat-card {
        background: #ffffff;
        border-radius: 16px;
        padding: 18px 18px 14px;
        box-shadow: 0 16px 34px rgba(15, 23, 42, 0.12);
        border: 1px solid #e2e8f0;
        display: flex;
        flex-direction: column;
        gap: 4px;
    }

    .stat-title {
        font-size: 0.85rem;
        color: #718096;
        display: flex;
        align-items: center;
        gap: 6px;
    }

    .stat-title span.icon {
        font-size: 1rem;
    }

    .stat-value {
        font-size: 1.7rem;
        font-weight: 700;
        color: #2d3748;
    }

    .stat-desc {
        font-size: 0.8rem;
        color: #a0aec0;
    }

    /* Card wrapper for tables */
    .card {
        background: #ffffff;
        border-radius: 20px;
        padding: 18px 18px 20px;
        box-shadow: 0 18px 40px rgba(15, 23, 42, 0.12);
        border: 1px solid #e2e8f0;
        margin-top: 16px;
    }

    .card-header {
        display: flex;
        justify-content: space-between;
        align-items: baseline;
        gap: 10px;
        margin-bottom: 8px;
    }

    .card-header p {
        font-size: 0.82rem;
        color: #718096;
        margin: 0;
    }

    /* Table */
    .table-wrapper {
        border-radius: 14px;
        border: 1px solid #e2e8f0;
        overflow-x: auto;
        margin-top: 8px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background: #ffffff;
        font-size: 0.86rem;
    }

    thead {
        background: #f7fafc;
    }

    th,
    td {
        padding: 10px 12px;
        text-align: left;
        border-bottom: 1px solid #edf2f7;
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

    /* Buttons */
    .btn-delete,
    .btn-view {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        padding: 6px 12px;
        border-radius: 999px;
        font-size: 0.78rem;
        font-weight: 600;
        text-decoration: none;
        border: none;
        cursor: pointer;
        transition: opacity 0.12s ease, transform 0.12s ease;
        margin-right: 6px;
    }

    .btn-delete {
        background: linear-gradient(135deg, #f56565, #e53e3e);
        color: #fff5f5;
    }

    .btn-view {
        background: linear-gradient(135deg, #38a169, #2f855a);
        color: #f0fff4;
    }

    .btn-delete:hover,
    .btn-view:hover {
        opacity: 0.92;
        transform: translateY(-1px);
    }

    .badge-role {
        display: inline-flex;
        align-items: center;
        gap: 4px;
        padding: 4px 10px;
        border-radius: 999px;
        background: #ebf4ff;
        color: #4c51bf;
        font-size: 0.75rem;
        font-weight: 600;
    }

    @media (max-width: 640px) {
        .header {
            flex-direction: column;
            align-items: flex-start;
            gap: 8px;
        }
    }
</style>
</head>

<body>

<div class="header">
    <div class="header-title">
        <h1><span class="icon">🏢</span> Apartment Rental – Admin panel</h1>
        <span class="sub">Manage apartments and users from a single, clean dashboard.</span>
    </div>
    <a href="logout.jsp" class="logout">Logout</a>
</div>

<div class="page">

    <h2 class="section-title">Overview</h2>

    <!-- Stats -->
    <div class="stats">
        <%
            Connection conStats = DBConnection.getConnection();
            Statement st = conStats.createStatement();

            ResultSet rsCount = st.executeQuery("SELECT COUNT(*) FROM apartments");
            rsCount.next();
            int totalApartments = rsCount.getInt(1);

            rsCount.close();
            st.close();
            conStats.close();
        %>

        <div class="stat-card">
            <div class="stat-title">
                <span class="icon">🏠</span> Total apartments
            </div>
            <div class="stat-value"><%= totalApartments %></div>
            <div class="stat-desc">All properties currently listed in the system.</div>
        </div>

        <div class="stat-card">
            <div class="stat-title">
                <span class="icon">🛡️</span> Admin
            </div>
            <div class="stat-value">Control</div>
            <div class="stat-desc">You can view and remove listings or inspect owners and renters.</div>
        </div>
    </div>

    <!-- Apartment Table -->
    <div class="card">
        <div class="card-header">
            <h2 class="section-title">All apartments</h2>
            <p>Review and, if needed, delete any apartment listing.</p>
        </div>

        <div class="table-wrapper">
            <table>
                <tr>
                    <th>ID</th>
                    <th>Owner ID</th>
                    <th>City</th>
                    <th>Rent (&#8377;)</th>
                    <th>Action</th>
                </tr>

                <%
                    Connection con = DBConnection.getConnection();
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM apartments ORDER BY apartment_id DESC");
                    ResultSet rs = ps.executeQuery();

                    while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("apartment_id") %></td>
                    <td><%= rs.getString("user_id") %></td>
                    <td><%= rs.getString("city") %></td>
                    <td><%= rs.getBigDecimal("rent") %></td>
                    <td>
                        <a class="btn-delete"
                           href="deleteApartment.jsp?id=<%= rs.getInt("apartment_id") %>"
                           onclick="return confirm('Are you sure you want to delete this apartment?');">
                           Delete
                        </a>

                        <a class="btn-view"
                           href="viewOwner.jsp?ownerId=<%= rs.getString("user_id") %>">
                           View owner
                        </a>
                    </td>
                </tr>
                <% } %>

                <%
                    rs.close();
                    ps.close();
                    con.close();
                %>
            </table>
        </div>
    </div>

    <!-- Renter Table -->
    <div class="card">
        <div class="card-header">
            <h2 class="section-title">All renters</h2>
            <p>Check registered renters and open their details quickly.</p>
        </div>

        <div class="table-wrapper">
            <table>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>User type</th>
                    <th>Action</th>
                </tr>

                <%
                    Connection conRenter = DBConnection.getConnection();
                    PreparedStatement psRenter = conRenter.prepareStatement(
                        "SELECT id, name, email, phone, user_type FROM users WHERE user_type='renter' ORDER BY id DESC"
                    );
                    ResultSet rsRenter = psRenter.executeQuery();

                    while (rsRenter.next()) {
                %>
                <tr>
                    <td><%= rsRenter.getString("id") %></td>
                    <td><%= rsRenter.getString("name") %></td>
                    <td><%= rsRenter.getString("email") %></td>
                    <td><%= rsRenter.getString("phone") %></td>
                    <td>
                        <span class="badge-role"><%= rsRenter.getString("user_type") %></span>
                    </td>
                    <td>
                        <a class="btn-view"
                           href="viewRenter.jsp?renterId=<%= rsRenter.getString("id") %>">
                           View
                        </a>
                    </td>
                </tr>

                <% } %>

                <%
                    rsRenter.close();
                    psRenter.close();
                    conRenter.close();
                %>
            </table>
        </div>
    </div>

</div>
</body>
</html>
