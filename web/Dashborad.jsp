<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Apartment Rental System | Welcome</title>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Roboto', sans-serif;
            min-height: 100vh;
            background: radial-gradient(circle at top left, #8fa3ff 0%, #667eea 30%, #1b1b2f 80%);
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            color: #1a202c;
        }

        .container {
            width: 100%;
            max-width: 1050px;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 26px;
            box-shadow: 0 26px 60px rgba(0, 0, 0, 0.35);
            display: grid;
            grid-template-columns: 1.2fr 1fr;
            overflow: hidden;
            position: relative;
            animation: fadeIn 0.9s ease-in-out;
        }

        .container::before {
            content: "";
            position: absolute;
            width: 180px;
            height: 180px;
            background: radial-gradient(circle, rgba(102, 126, 234, 0.2), transparent);
            top: -60px;
            right: -40px;
            pointer-events: none;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(16px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* LEFT SIDE (Hero) */
        .left {
            padding: 46px 46px 40px 46px;
            background: linear-gradient(135deg, #f7f9ff, #eef2ff);
            display: flex;
            flex-direction: column;
            justify-content: center;
            border-right: 1px solid #e2e8f0;
            position: relative;
        }

        .badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(102, 126, 234, 0.08);
            border-radius: 999px;
            padding: 6px 12px;
            font-size: 0.78rem;
            color: #4c51bf;
            font-weight: 500;
            margin-bottom: 16px;
        }

        .badge span.dot {
            width: 8px;
            height: 8px;
            border-radius: 999px;
            background: #48bb78;
        }

        .left h1 {
            font-size: 2.4rem;
            color: #1a202c;
            margin-bottom: 14px;
            line-height: 1.2;
        }

        .left h1 span {
            color: #4c51bf;
        }

        .left p {
            font-size: 1rem;
            color: #4a5568;
            line-height: 1.7;
            max-width: 420px;
        }

        .highlight-strip {
            margin-top: 20px;
            padding: 10px 14px;
            border-radius: 14px;
            background: rgba(255, 255, 255, 0.9);
            border: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 0.88rem;
            color: #2d3748;
        }

        .highlight-strip span.icon {
            font-size: 1.3rem;
        }

        .features {
            margin-top: 24px;
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 10px;
        }

        .feature-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 0.9rem;
            color: #4a5568;
        }

        .feature-item span.bullet {
            width: 20px;
            height: 20px;
            border-radius: 999px;
            background: rgba(102, 126, 234, 0.15);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #4c51bf;
            font-size: 0.9rem;
        }

        .stat-row {
            margin-top: 26px;
            display: flex;
            gap: 18px;
            flex-wrap: wrap;
        }

        .stat-card {
            padding: 10px 14px;
            border-radius: 16px;
            background: rgba(255, 255, 255, 0.9);
            border: 1px solid #e2e8f0;
            min-width: 120px;
        }

        .stat-card .value {
            font-size: 1.1rem;
            font-weight: 700;
            color: #2d3748;
        }

        .stat-card .label {
            font-size: 0.75rem;
            color: #718096;
        }

        /* RIGHT SIDE (Auth CTA) */
        .right {
            padding: 46px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: stretch;
            background: linear-gradient(145deg, rgba(26, 32, 44, 0.96), rgba(26, 32, 44, 0.98));
            color: #edf2f7;
            position: relative;
        }

        .right::before {
            content: "";
            position: absolute;
            inset: 16px;
            border-radius: 22px;
            border: 1px solid rgba(148, 163, 184, 0.45);
            pointer-events: none;
        }

        .status {
            font-size: 0.98rem;
            color: #e2e8f0;
            margin-bottom: 26px;
            z-index: 1;
        }

        .status strong {
            color: #f6e05e;
        }

        .status small {
            display: block;
            margin-top: 6px;
            font-size: 0.78rem;
            color: #a0aec0;
        }

        .btn {
            width: 100%;
            padding: 13px;
            margin: 7px 0;
            font-size: 1rem;
            font-weight: 600;
            color: #f7fafc;
            background: linear-gradient(135deg, #667eea, #764ba2);
            border: none;
            border-radius: 999px;
            text-decoration: none;
            text-align: center;
            transition: all 0.22s ease;
            box-shadow: 0 12px 25px rgba(0, 0, 0, 0.35);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            position: relative;
            z-index: 1;
        }

        .btn.signup {
            background: linear-gradient(135deg, #38b2ac, #667eea);
        }

        .btn.logout {
            background: linear-gradient(135deg, #f56565, #e53e3e);
        }

        .btn::before {
            content: attr(data-icon);
            font-size: 1.1rem;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 18px 32px rgba(0, 0, 0, 0.45);
            filter: brightness(1.03);
        }

        .btn:active {
            transform: translateY(0);
            box-shadow: 0 10px 18px rgba(0, 0, 0, 0.35);
        }

        .divider {
            margin: 16px 0;
            text-align: center;
            font-size: 0.8rem;
            color: #a0aec0;
            position: relative;
            z-index: 1;
        }

        .divider::before,
        .divider::after {
            content: "";
            position: absolute;
            top: 50%;
            width: 34%;
            height: 1px;
            background: rgba(148, 163, 184, 0.6);
        }

        .divider::before {
            left: 0;
        }

        .divider::after {
            right: 0;
        }

        .footer {
            margin-top: 30px;
            font-size: 0.78rem;
            color: #a0aec0;
            text-align: center;
            z-index: 1;
        }

        .footer span.brand {
            color: #90cdf4;
        }

        /* RESPONSIVE */
        @media (max-width: 880px) {
            .container {
                grid-template-columns: 1fr;
            }

            .left {
                border-right: none;
                border-bottom: 1px solid #e2e8f0;
                padding: 32px 26px 28px;
            }

            .right {
                padding: 30px 24px 26px;
            }

            .left h1 {
                font-size: 2rem;
            }

            .features {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 480px) {
            body {
                padding: 10px;
            }

            .container {
                border-radius: 20px;
            }
        }
    </style>
</head>
<body>

<%
    HttpSession sess = request.getSession(false);
    String userId = (sess != null) ? (String) sess.getAttribute("userId") : null;
    String userType = (sess != null) ? (String) sess.getAttribute("userType") : null;
%>

<div class="container">

    <!-- LEFT SECTION -->
    <div class="left">
        <div class="badge">
            <span class="dot"></span>
            Smart rentals for modern living
        </div>

        <h1>🏠 <span>Apartment Rental System</span></h1>

        <p>
            Manage apartment listings, connect with trusted tenants, and handle rentals securely —
            all from a single, easy-to-use dashboard.
        </p>

        <div class="highlight-strip">
            <span class="icon">✨</span>
            <span>Save time on calls and paperwork. Go digital with verified tenants and secure profiles.</span>
        </div>

        <div class="features">
            <div class="feature-item">
                <span class="bullet">1</span>
                <span>List apartments in minutes</span>
            </div>
            <div class="feature-item">
                <span class="bullet">2</span>
                <span>Search & filter rentals quickly</span>
            </div>
            <div class="feature-item">
                <span class="bullet">3</span>
                <span>Secure login & user profiles</span>
            </div>
            <div class="feature-item">
                <span class="bullet">4</span>
                <span>Owner & renter friendly UI</span>
            </div>
        </div>

        <div class="stat-row">
            <div class="stat-card">
                <div class="value">24/7</div>
                <div class="label">Access from anywhere</div>
            </div>
            <div class="stat-card">
                <div class="value">Fast</div>
                <div class="label">Quick onboarding flow</div>
            </div>
        </div>
    </div>

    <!-- RIGHT SECTION -->
    <div class="right">

        <div class="status">
            <% if (userId != null) { %>
                Welcome back, <strong><%= userId %></strong>!
                <br>
                You are logged in as <strong><%= userType %></strong>.
                <small>Continue managing your properties or explore new rentals.</small>
            <% } else { %>
                New here? Create an account as an owner or renter to get started.
                <small>Already registered? Log in to access your dashboard.</small>
            <% } %>
        </div>

        <% if (userId == null) { %>
            <a href="profile.jsp" class="btn signup" data-icon="📝">
                Sign Up
            </a>
            <a href="login.jsp" class="btn login" data-icon="🔒">
                Login
            </a>
        <% } else { %>
            <a href="logout.jsp" class="btn logout" data-icon="🚪">
                Logout
            </a>
        <% } %>

        <div class="divider">Secure • Fast • Paperless</div>

        <div class="footer">
            &copy; 2025 <span class="brand">Apartment Rental System</span>. All rights reserved.
        </div>
    </div>

</div>

</body>
</html>
