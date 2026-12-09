<%@ page import="com.rental.util.DBConnection, java.sql.*" %>
<%
    String userId = request.getParameter("userId");
    String name = request.getParameter("name");

    if (userId == null || name == null) {
        response.sendRedirect("login.jsp?error=1");
        return;
    }

    /* ================= ADMIN LOGIN ================= */
    String adminUserId = System.getenv("ADMIN_USER_ID");
    String adminName = System.getenv("ADMIN_NAME");

    if (adminUserId != null && adminName != null
            && adminUserId.equals(userId) && adminName.equals(name)) {

        session.setAttribute("userId", userId);
        session.setAttribute("userType", "admin");

        response.sendRedirect("admin.jsp");
        return;
    }

    /* ================= NORMAL USER LOGIN ================= */
    try {
        Connection con = DBConnection.getConnection();
        if (con == null) throw new Exception("DB connection failed");

        PreparedStatement ps = con.prepareStatement(
            "SELECT USER_TYPE FROM USERS WHERE ID = ? AND NAME = ?"
        );
        ps.setString(1, userId);
        ps.setString(2, name);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            String userType = rs.getString("USER_TYPE");

            session.setAttribute("userId", userId);
            session.setAttribute("userType", userType);
            session.setAttribute("ownerName", name);

            response.sendRedirect("home.jsp");
        } else {
            response.sendRedirect("login.jsp?error=1");
        }

        rs.close();
        ps.close();
        con.close();

    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("login.jsp?error=1");
    }
%>
