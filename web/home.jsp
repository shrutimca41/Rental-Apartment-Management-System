<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, com.rental.util.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Apartment Rental - Home</title>

<%
    String userId = (String) session.getAttribute("userId");
    String userType = (String) session.getAttribute("userType");

    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #f5fbff 0%, #dde9ff 40%, #fef6ff 100%);
        margin: 0;
        color: #1a202c;
    }

    a {
        text-decoration: none;
    }

    /* TOP BAR */
    .top-bar {
        position: sticky;
        top: 0;
        z-index: 20;
        background: rgba(255, 255, 255, 0.96);
        backdrop-filter: blur(14px);
        border-bottom: 1px solid #e2e8f0;
        padding: 10px 24px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    .top-left {
        display: flex;
        flex-direction: column;
        gap: 4px;
        font-size: 0.86rem;
        color: #4a5568;
    }

    .top-left span.id {
        font-weight: 600;
        color: #2d3748;
    }

    .top-center {
        text-align: center;
        flex: 1;
    }

    .top-center h2 {
        font-size: 1.4rem;
        color: #2d3748;
    }

    .top-center h2 span {
        color: #4f46e5;
    }

    .top-actions {
        display: flex;
        gap: 8px;
        flex-wrap: wrap;
        justify-content: flex-end;
    }

    .btn {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 6px;
        background: linear-gradient(135deg, #4f46e5, #7c3aed);
        color: #ffffff;
        padding: 8px 14px;
        border-radius: 999px;
        font-size: 0.82rem;
        font-weight: 600;
        border: none;
        cursor: pointer;
        box-shadow: 0 8px 18px rgba(88, 80, 236, 0.35);
        transition: transform 0.12s ease, box-shadow 0.12s ease, filter 0.12s ease;
    }

    .btn span.icon {
        font-size: 0.98rem;
    }

    .btn:hover {
        transform: translateY(-1px);
        box-shadow: 0 12px 25px rgba(88, 80, 236, 0.45);
        filter: brightness(1.04);
    }

    .btn.logout {
        background: linear-gradient(135deg, #f56565, #e53e3e);
        box-shadow: 0 8px 18px rgba(229, 62, 62, 0.38);
    }

    .btn.logout:hover {
        box-shadow: 0 12px 24px rgba(229, 62, 62, 0.5);
    }

    /* PAGE WRAPPER */
    .page {
        max-width: 1200px;
        margin: 24px auto 40px;
        padding: 0 16px;
    }

    /* FILTER CARD */
    .filter-card {
        background: #ffffff;
        border-radius: 18px;
        padding: 14px 18px;
        box-shadow: 0 14px 30px rgba(15, 23, 42, 0.08);
        border: 1px solid #e2e8f0;
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 12px;
        margin-bottom: 22px;
    }

    .filter-title {
        font-size: 0.9rem;
        font-weight: 600;
        color: #4a5568;
        margin-right: 8px;
    }

    .filter-group {
        display: flex;
        align-items: center;
        gap: 6px;
        margin-right: 12px;
    }

    .filter-label {
        font-size: 0.85rem;
        color: #4a5568;
        font-weight: 500;
    }

    select {
        padding: 8px 10px;
        border-radius: 999px;
        border: 1px solid #cbd5e0;
        background: #f7fafc;
        font-size: 0.85rem;
        color: #2d3748;
        outline: none;
        min-width: 150px;
        transition: border-color 0.15s ease, box-shadow 0.15s ease, background 0.15s ease;
    }

    select:focus {
        border-color: #4f46e5;
        box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.45);
        background: #ffffff;
    }

    .btn.secondary {
        background: transparent;
        color: #e53e3e;
        border: 1px solid #fecaca;
        box-shadow: none;
        padding-inline: 14px;
    }

    .btn.secondary:hover {
        background: #fff5f5;
        transform: none;
        box-shadow: 0 0 0 1px rgba(248, 113, 113, 0.4);
    }

    /* LISTING AREA */
    .list-header {
        display: flex;
        justify-content: space-between;
        align-items: baseline;
        margin-bottom: 10px;
        gap: 10px;
    }

    .list-header h3 {
        font-size: 1.1rem;
        color: #2d3748;
    }

    .list-header span {
        font-size: 0.85rem;
        color: #718096;
    }

    /* APARTMENT CARD */
    .card {
        background: #ffffff;
        border-radius: 18px;
        display: flex;
        flex-wrap: wrap;
        overflow: hidden;
        margin-bottom: 18px;
        box-shadow: 0 16px 34px rgba(15, 23, 42, 0.09);
        border: 1px solid #e2e8f0;
    }

    .card-left {
        position: relative;
        flex: 0 0 280px;
        max-width: 100%;
    }

    .card img {
        width: 100%;
        height: 210px;
        object-fit: cover;
        display: block;
    }

    .badge-status {
        position: absolute;
        top: 12px;
        left: 12px;
        padding: 4px 10px;
        border-radius: 999px;
        font-size: 0.75rem;
        font-weight: 600;
        color: #1a202c;
        background: #c6f6d5; /* default greenish */
    }

    .badge-status.booked {
        background: #fed7d7;
        color: #742a2a;
    }

    .badge-status.pending {
        background: #fefcbf;
        color: #744210;
    }

    .card-right {
        flex: 1;
        padding: 16px 18px 14px;
        display: flex;
        flex-direction: column;
        gap: 4px;
    }

    .price-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 12px;
    }

    .price {
        color: #16a34a;
        font-size: 1.1rem;
        font-weight: 700;
    }

    .price span.unit {
        font-size: 0.9rem;
        color: #4a5568;
        font-weight: 500;
    }

    .pill {
        padding: 4px 10px;
        border-radius: 999px;
        font-size: 0.75rem;
        background: #ebf4ff;
        color: #4c51bf;
        font-weight: 500;
    }

    .address {
        font-size: 0.88rem;
        color: #4a5568;
        margin-top: 4px;
    }

    .meta {
        font-size: 0.84rem;
        color: #4a5568;
        margin-top: 4px;
    }

    .meta b {
        color: #2d3748;
    }

    .docs {
        font-size: 0.82rem;
        color: #718096;
        margin-top: 4px;
    }

    .docs b {
        color: #4a5568;
    }

    @media (max-width: 800px) {
        .card {
            flex-direction: column;
        }
        .card-left {
            flex: 0 0 auto;
        }
        .top-bar {
            flex-direction: column;
            align-items: flex-start;
            gap: 8px;
        }
        .top-center {
            text-align: left;
        }
        .top-actions {
            width: 100%;
            justify-content: flex-start;
        }
    }

    @media (max-width: 520px) {
        .filter-card {
            flex-direction: column;
            align-items: flex-start;
        }
    }
</style>
</head>

<%
    List<String> cityList = new ArrayList<String>();

    try {
        Connection conCity = DBConnection.getConnection();
        PreparedStatement psCity =
            conCity.prepareStatement("SELECT DISTINCT city FROM apartments ORDER BY city");
        ResultSet rsCity = psCity.executeQuery();

        while (rsCity.next()) {
            cityList.add(rsCity.getString("city"));
        }

        rsCity.close();
        psCity.close();
        conCity.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

    String selectedCity = request.getParameter("city");
%>

<body>

<div class="top-bar">
    <div class="top-left">
        <span>User ID: <span class="id"><%= userId %></span></span>
        <span>Role: <%= userType %></span>
    </div>

    <div class="top-center">
        <h2>🏠 <span>Apartment Rental System</span></h2>
    </div>

    <div class="top-actions">
        <% if ("owner".equals(userType)) { %>
            <a href="addApartment.jsp" class="btn">
                <span class="icon">➕</span> Add Apartment
            </a>
            <a href="ownerDashboard.jsp" class="btn">
                <span class="icon">📂</span> My Apartments
            </a>
        <% } %>
        <a href="logout.jsp" class="btn logout">
            <span class="icon">🚪</span> Logout
        </a>
        <% if ("renter".equals(userType)) { %>
    <a href="renterDashboard.jsp" class="btn">
        <span class="icon">📋</span> My Requests
    </a>
<% } %>

    </div>
</div>

<div class="page">

    <!-- FILTER FORM -->
    <form method="get" class="filter-card">
        <span class="filter-title">Filter apartments</span>

        <div class="filter-group">
            <span class="filter-label">City</span>
            <select name="city">
                <option value="">All cities</option>
                <% for (String c : cityList) { %>
                    <option value="<%= c %>"
                        <%= c.equals(selectedCity) ? "selected" : "" %>>
                        <%= c %>
                    </option>
                <% } %>
            </select>
        </div>

        <div class="filter-group">
            <span class="filter-label">Rent</span>
            <select name="rentRange">
                <option value="">Any range</option>
                <option value="5000-6500">5000 - 6500</option>
                <option value="6500-8000">6500 - 8000</option>
                <option value="8000-10000">8000 - 10000</option>
            </select>
        </div>

        <button type="submit" class="btn">
            <span class="icon">🔎</span> Apply
        </button>
        <a href="home.jsp" class="btn secondary">
            Reset
        </a>
    </form>

    <!-- APARTMENT LIST -->
    <div class="list-header">
        <h3>Available apartments</h3>
        <span>Use filters above to narrow your search.</span>
    </div>

<%
    String city = request.getParameter("city");
    String rentRange = request.getParameter("rentRange");

    try {
        Connection con = DBConnection.getConnection();

        String sql =
            "SELECT a.*, u.name AS owner_name, u.phone AS owner_phone " +
            "FROM apartments a JOIN users u ON a.user_id = u.id WHERE 1=1";

        sql += " AND a.status = 'Available'";

        if (city != null && !city.trim().isEmpty()) {
            sql += " AND a.city = ?";
        }

        if (rentRange != null && !rentRange.isEmpty()) {
            sql += " AND a.rent BETWEEN ? AND ?";
        }

        PreparedStatement ps = con.prepareStatement(sql);

        int index = 1;

        if (city != null && !city.trim().isEmpty()) {
            ps.setString(index++, city);
        }

        if (rentRange != null && !rentRange.isEmpty()) {
            String[] range = rentRange.split("-");
            ps.setInt(index++, Integer.parseInt(range[0]));
            ps.setInt(index++, Integer.parseInt(range[1]));
        }

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {

            String status = rs.getString("status");
            String statusClass = "badge-status";
            if ("Booked".equals(status)) {
                statusClass += " booked";
            } else if (!"Available".equals(status)) {
                statusClass += " pending";
            }
%>

    <div class="card">
        <div class="card-left">
            <img src="<%= request.getContextPath() + rs.getString("photo1") %>">
            <div class="<%= statusClass %>"><%= status %></div>
        </div>

        <div class="card-right">
            <div class="price-row">
                <div class="price">
                    &#8377;  <%= rs.getBigDecimal("rent") %> <span class="unit">/ month</span>
                </div>
                <div class="pill">Deposit:  &#8377; <%= rs.getBigDecimal("deposit") %></div>
            </div>

            <div class="address">
                <b><%= rs.getString("area") %></b>,
                <%= rs.getString("city") %>,
                <%= rs.getString("state") %> - <%= rs.getString("pincode") %><br>
                <span style="font-size:0.8rem;color:#a0aec0;">
                    <%= rs.getString("address") %>
                </span>
            </div>

            <div class="meta">
                <b>Owner:</b> <%= rs.getString("owner_name") %> &nbsp; • &nbsp;
                <b>Contact:</b> <%= rs.getString("owner_phone") %>
            </div>

                        <div class="docs">
                <b>Documents:</b><br>
                <%= rs.getString("documents") %>
            </div>

            <% if ("renter".equals(userType)) { %>
                <!-- Request visit button visible only for renters -->
                <div style="margin-top:10px;">
                    <button type="button"
                            class="btn"
                            style="padding:6px 12px;font-size:0.8rem;"
                            onclick="openRequestModal(<%= rs.getInt("apartment_id") %>)">
                        🔔 Request visit / I’m interested
                    </button>
                </div>
            <% } %>

            
            <% if ("renter".equals(userType)) { %>
    <div style="margin-top:6px;display:flex;gap:8px;flex-wrap:wrap;">
        <!-- existing Request visit button here -->

        <!-- Save / Favourite -->
        <form method="post" action="saveApartment.jsp" style="display:inline;">
            <input type="hidden" name="apartmentId" value="<%= rs.getInt("apartment_id") %>">
            <button type="submit"
                    style="padding:5px 10px;border-radius:999px;border:1px solid #fecaca;
                           background:#fff5f5;color:#c53030;font-size:0.78rem;
                           font-weight:600;cursor:pointer;">
                ❤ Save
            </button>
        </form>
    </div>
<% } %>


        </div>
    </div>

<%
        }

        rs.close();
        ps.close();
        con.close();

    } catch (Exception e) {
        out.println("<p style='color:#e53e3e;'>Error loading apartments</p>");
        e.printStackTrace();
    }
%>

</div>



<!-- Request Modal -->
<div id="requestModal" style="display:none;
     position:fixed; inset:0;
     background:rgba(0,0,0,0.4);
     align-items:center; justify-content:center; z-index:50;">
    <div style="background:#ffffff; border-radius:16px; padding:18px 18px 16px;
                width:100%; max-width:420px; box-shadow:0 18px 40px rgba(15,23,42,0.3);">
        <h3 style="margin:0 0 6px; font-size:1.1rem; color:#2d3748;">
            Request a visit
        </h3>
        <p style="font-size:0.85rem; color:#718096; margin:0 0 10px;">
            Send your interest to the owner for this apartment.
        </p>

        <form method="post" action="requestVisitProcess.jsp">
            <!-- set from JS -->
            <input type="hidden" id="modalApartmentId" name="apartmentId">

            <div style="margin-bottom:10px;">
                <label style="font-size:0.8rem;font-weight:600;color:#4a5568;">
                    Preferred date
                </label>
                <input type="date" name="preferredDate" required
                       style="width:100%;padding:8px 9px;border-radius:8px;
                              border:1px solid #cbd5e0;font-size:0.85rem;">
            </div>

            <div style="margin-bottom:10px;">
                <label style="font-size:0.8rem;font-weight:600;color:#4a5568;">
                    Message (optional)
                </label>
                <textarea name="message" rows="3"
                          placeholder="e.g. I would like to visit on weekend, anytime after 5 PM."
                          style="width:100%;padding:8px 9px;border-radius:8px;
                                 border:1px solid #cbd5e0;font-size:0.85rem;"></textarea>
            </div>

            <div style="display:flex;justify-content:flex-end;gap:8px;margin-top:6px;">
                <button type="button"
                        onclick="closeRequestModal()"
                        style="padding:7px 12px;border-radius:999px;border:1px solid #e2e8f0;
                               background:#ffffff;font-size:0.8rem;cursor:pointer;">
                    Cancel
                </button>
                <button type="submit"
                        style="padding:7px 14px;border-radius:999px;border:none;
                               background:linear-gradient(135deg,#4f46e5,#7c3aed);
                               color:#f7fafc;font-size:0.8rem;font-weight:600;cursor:pointer;">
                    Send request
                </button>
            </div>
        </form>
    </div>
</div>

<script>
function openRequestModal(apartmentId) {
    document.getElementById('modalApartmentId').value = apartmentId;
    document.getElementById('requestModal').style.display = 'flex';
}

function closeRequestModal() {
    document.getElementById('requestModal').style.display = 'none';
}
</script>

</body>
</html>
