<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | Apartment Rental System</title>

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
        margin: 0;
        background: radial-gradient(circle at top left, #8fa3ff 0%, #667eea 30%, #1b1b2f 80%);
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 20px;
    }

    .wrapper {
        width: 100%;
        max-width: 430px;
    }

    .brand {
        text-align: center;
        margin-bottom: 18px;
        color: #e2e8f0;
        font-size: 0.9rem;
    }

    .brand span.name {
        font-weight: 600;
        color: #f6e05e;
    }

    .container {
        background: rgba(15, 23, 42, 0.78);
        border-radius: 22px;
        padding: 28px 26px 24px;
        box-shadow: 0 22px 45px rgba(0, 0, 0, 0.6);
        backdrop-filter: blur(18px) saturate(140%);
        border: 1px solid rgba(148, 163, 184, 0.6);
        color: #edf2f7;
        position: relative;
        overflow: hidden;
    }

    .container::before {
        content: "";
        position: absolute;
        width: 130px;
        height: 130px;
        background: radial-gradient(circle, rgba(102, 126, 234, 0.3), transparent);
        top: -40px;
        right: -20px;
        opacity: 0.9;
        pointer-events: none;
    }

    h2 {
        font-size: 1.6rem;
        margin-bottom: 6px;
        display: flex;
        align-items: center;
        gap: 8px;
        position: relative;
        z-index: 1;
    }

    h2 span.icon {
        font-size: 1.5rem;
    }

    .subtitle {
        font-size: 0.9rem;
        color: #cbd5e0;
        margin-bottom: 18px;
        position: relative;
        z-index: 1;
    }

    .error {
        background: rgba(254, 215, 215, 0.16);
        color: #fed7d7;
        padding: 10px 12px;
        border-radius: 10px;
        margin-bottom: 14px;
        text-align: center;
        border: 1px solid rgba(252, 129, 129, 0.7);
        font-size: 0.9rem;
        position: relative;
        z-index: 1;
    }

    .input-group {
        margin-bottom: 14px;
        position: relative;
        z-index: 1;
    }

    label {
        display: block;
        font-size: 0.85rem;
        font-weight: 500;
        margin-bottom: 6px;
        color: #e2e8f0;
    }

    input {
        width: 100%;
        padding: 11px 12px;
        border-radius: 10px;
        border: 1px solid rgba(148, 163, 184, 0.8);
        background: rgba(15, 23, 42, 0.85);
        color: #e2e8f0;
        font-size: 0.9rem;
        outline: none;
        transition: border-color 0.18s ease, box-shadow 0.18s ease, background 0.18s ease, transform 0.08s ease;
    }

    input::placeholder {
        color: #a0aec0;
    }

    input:focus {
        border-color: #7f5af0;
        box-shadow: 0 0 0 1px rgba(127, 90, 240, 0.7);
        background: rgba(15, 23, 42, 0.98);
        transform: translateY(-1px);
    }

    .btn {
        width: 100%;
        padding: 11px;
        margin-top: 4px;
        background: linear-gradient(135deg, #667eea, #764ba2);
        color: #f7fafc;
        border: none;
        border-radius: 999px;
        cursor: pointer;
        font-size: 0.98rem;
        font-weight: 600;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        box-shadow: 0 14px 28px rgba(0, 0, 0, 0.5);
        transition: transform 0.12s ease, box-shadow 0.12s ease, filter 0.12s ease;
        position: relative;
        z-index: 1;
    }

    .btn span.arrow {
        font-size: 1.1rem;
        transition: transform 0.12s ease;
    }

    .btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 18px 32px rgba(0, 0, 0, 0.65);
        filter: brightness(1.04);
    }

    .btn:hover span.arrow {
        transform: translateX(3px);
    }

    .footer-text {
        margin-top: 16px;
        font-size: 0.78rem;
        color: #a0aec0;
        text-align: center;
        position: relative;
        z-index: 1;
    }

    .footer-text a {
        color: #90cdf4;
        text-decoration: none;
        font-weight: 500;
    }

    .footer-text a:hover {
        text-decoration: underline;
    }

    @media (max-width: 480px) {
        body {
            padding: 12px;
        }
        .container {
            padding: 22px 18px 20px;
            border-radius: 18px;
        }
    }
</style>
</head>
<body>

<div class="wrapper">
    <div class="brand">
        Welcome back to <span class="name">Apartment Rental System</span>
    </div>

    <div class="container">
        <h2><span class="icon">🔐</span> Login</h2>
        <p class="subtitle">Enter your Owner ID and full name to access your dashboard.</p>

        <% if (request.getParameter("error") != null) { %>
            <div class="error">Invalid Owner ID or Name. Please try again.</div>
        <% } %>

        <form method="post" action="loginProcess.jsp">
            <div class="input-group">
                <label for="userId">Owner ID</label>
                <input type="text" id="userId" name="userId" placeholder="Enter your Owner ID" required>
            </div>

            <div class="input-group">
                <label for="name">Full Name</label>
                <input type="text" id="name" name="name" placeholder="Enter your full name" required>
            </div>

            <button class="btn" type="submit">
                Login
                <span class="arrow">➜</span>
            </button>
        </form>

        <div class="footer-text">
            New here? <a href="profile.jsp">Create your profile</a> to get started.
        </div>
    </div>
</div>

</body>
</html>
