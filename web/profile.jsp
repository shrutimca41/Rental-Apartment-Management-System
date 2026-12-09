<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Complete Profile</title>

<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: Arial, sans-serif;
        min-height: 100vh;
        margin: 0;
        background: radial-gradient(circle at top, #7f5af0, #16161a);
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 20px;
    }

    .container {
        width: 100%;
        max-width: 520px;
        background: rgba(255, 255, 255, 0.12);
        border-radius: 20px;
        padding: 30px 28px 26px;
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.35);
        backdrop-filter: blur(16px) saturate(130%);
        border: 1px solid rgba(255, 255, 255, 0.22);
        color: #f7fafc;
        position: relative;
        overflow: hidden;
    }

    .container::before {
        content: "";
        position: absolute;
        width: 150px;
        height: 150px;
        background: radial-gradient(circle, rgba(255, 255, 255, 0.35), transparent);
        top: -60px;
        right: -40px;
        opacity: 0.7;
        pointer-events: none;
    }

    h2 {
        font-size: 24px;
        margin-bottom: 8px;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    h2 span.icon {
        font-size: 26px;
    }

    .subtitle {
        font-size: 13px;
        color: #e2e8f0;
        margin-bottom: 22px;
    }

    .input-group {
        margin-bottom: 16px;
        position: relative;
    }

    label {
        font-size: 13px;
        font-weight: bold;
        display: block;
        margin-bottom: 6px;
        color: #e2e8f0;
    }

    label span.required {
        color: #f56565;
    }

    input,
    select {
        width: 100%;
        padding: 11px 12px;
        border-radius: 10px;
        border: 1px solid rgba(226, 232, 240, 0.7);
        background: rgba(15, 23, 42, 0.55);
        color: #edf2f7;
        font-size: 14px;
        outline: none;
        transition: border-color 0.2s ease, box-shadow 0.2s ease, background 0.2s ease, transform 0.08s ease;
    }

    input::placeholder {
        color: #a0aec0;
    }

    select {
        cursor: pointer;
    }

    input:focus,
    select:focus {
        border-color: #7f5af0;
        box-shadow: 0 0 0 1px rgba(127, 90, 240, 0.7);
        background: rgba(15, 23, 42, 0.9);
        transform: translateY(-1px);
    }

    input[type="file"] {
        padding: 9px 10px;
        cursor: pointer;
        background: rgba(15, 23, 42, 0.8);
    }

    .hint {
        font-size: 11px;
        color: #cbd5f5;
        margin-top: 4px;
    }

    .row-2 {
        display: flex;
        gap: 12px;
    }

    .row-2 .input-group {
        flex: 1;
    }

    .btn {
        width: 100%;
        padding: 13px;
        margin-top: 6px;
        background: linear-gradient(135deg, #7f5af0, #2cb67d);
        color: #fdfdfd;
        border: none;
        border-radius: 999px;
        cursor: pointer;
        font-size: 15px;
        font-weight: bold;
        letter-spacing: 0.02em;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        box-shadow: 0 12px 24px rgba(0, 0, 0, 0.45);
        transition: transform 0.12s ease, box-shadow 0.12s ease, filter 0.15s ease;
    }

    .btn span.arrow {
        transition: transform 0.15s ease;
        font-size: 16px;
    }

    .btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 18px 30px rgba(0, 0, 0, 0.6);
        filter: brightness(1.05);
    }

    .btn:active {
        transform: translateY(0);
        box-shadow: 0 10px 18px rgba(0, 0, 0, 0.45);
    }

    .btn:hover span.arrow {
        transform: translateX(4px);
    }

    .error {
        background: rgba(254, 215, 215, 0.18);
        color: #fed7d7;
        padding: 10px 12px;
        margin-bottom: 16px;
        border-radius: 10px;
        border: 1px solid rgba(252, 129, 129, 0.75);
        font-size: 13px;
    }

    .note {
        margin-top: 12px;
        font-size: 11px;
        color: #cbd5e0;
        text-align: center;
    }

    @media (max-width: 600px) {
        .container {
            padding: 22px 18px 20px;
        }

        h2 {
            font-size: 20px;
        }

        .row-2 {
            flex-direction: column;
        }
    }
</style>

</head>
<body>

<div class="container">
    <h2><span class="icon">👤</span> Complete your profile</h2>
    <p class="subtitle">Fill in a few details so that we can verify your identity and secure your account.</p>

    <%
        String error = request.getParameter("error");
        if (error != null) {
    %>
        <div class="error">Error: <%= error %></div>
    <% } %>

    <form method="POST" action="profileProcess.jsp" enctype="multipart/form-data">

        <div class="input-group">
            <label>Full Name <span class="required">*</span></label>
            <input type="text" name="name" placeholder="Enter your full name" required>
        </div>

        <div class="row-2">
            <div class="input-group">
                <label>Email <span class="required">*</span></label>
                <input type="email" name="email" placeholder="you@example.com" required>
            </div>

            <div class="input-group">
                <label>Phone <span class="required">*</span></label>
                <input type="tel" name="phone" placeholder="+91 98765 43210" required>
            </div>
        </div>




        <div class="input-group">
            <label>I am a <span class="required">*</span></label>
            <select name="userType" required>
                <option value="">Select user type</option>
                <option value="owner">Property Owner</option>
                <option value="renter">Renter</option>
            </select>
        </div>

        <div class="input-group">
            <label>Aadhaar Card (PDF) <span class="required">*</span></label>
            <input type="file" name="aadhar" accept=".pdf" required>
            <p class="hint">Upload a clear scanned copy of your Aadhaar card in PDF format.</p>
        </div>

        <div class="input-group">
            <label>PAN Card (PDF) <span class="required">*</span></label>
            <input type="file" name="pan" accept=".pdf" required>
            <p class="hint">Upload a clear scanned copy of your PAN card in PDF format.</p>
        </div>

        <button type="submit" class="btn">
            Complete Profile
            <span class="arrow">➜</span>
        </button>

        <p class="note">
            Your documents are encrypted and stored securely. Only authorized verification teams can access them.
        </p>
    </form>
</div>

    
    
</body>
</html>
