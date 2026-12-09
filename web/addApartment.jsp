<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String userType = (String) session.getAttribute("userType");

if (!"owner".equals(userType)) {
    response.sendRedirect("home.jsp");
    return;
}

String userId = (String) session.getAttribute("userId");

if (userId == null || !userId.startsWith("OWNER_")) {
    response.sendRedirect("dashboard.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Apartment | Apartment Rental System</title>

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
            background: linear-gradient(135deg, #f5fbff 0%, #dde9ff 40%, #fef6ff 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px 16px;
        }

        .wrapper {
            width: 100%;
            max-width: 840px;
        }

        .back-link {
            font-size: 0.85rem;
            color: #4f46e5;
            margin-bottom: 10px;
        }

        .back-link a {
            color: #4f46e5;
            text-decoration: none;
        }

        .back-link a:hover {
            text-decoration: underline;
        }

        .container {
            background: #ffffff;
            border-radius: 24px;
            padding: 26px 26px 22px;
            box-shadow: 0 22px 48px rgba(15, 23, 42, 0.16);
            border: 1px solid #e2e8f0;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            gap: 10px;
            margin-bottom: 18px;
        }

        .header-title {
            display: flex;
            flex-direction: column;
            gap: 4px;
        }

        .header-title h2 {
            font-size: 1.5rem;
            color: #1a202c;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .header-title h2 span.icon {
            font-size: 1.6rem;
        }

        .header-title p {
            font-size: 0.9rem;
            color: #4a5568;
        }

        .owner-chip {
            padding: 6px 12px;
            border-radius: 999px;
            background: #ebf4ff;
            font-size: 0.8rem;
            color: #4c51bf;
            font-weight: 600;
            white-space: nowrap;
        }

        form {
            margin-top: 6px;
        }

        .grid {
            display: grid;
            grid-template-columns: minmax(0, 1.2fr) minmax(0, 1fr);
            gap: 18px 20px;
        }

        .section-title {
            font-size: 0.85rem;
            font-weight: 600;
            color: #4a5568;
            margin-bottom: 6px;
            text-transform: uppercase;
            letter-spacing: 0.04em;
        }

        .input-group {
            margin-bottom: 12px;
        }

        label {
            font-size: 0.85rem;
            font-weight: 600;
            color: #2d3748;
            display: block;
            margin-bottom: 4px;
        }

        label span.required {
            color: #e53e3e;
        }

        input,
        textarea {
            width: 100%;
            padding: 9px 10px;
            border-radius: 10px;
            border: 1px solid #cbd5e0;
            font-size: 0.9rem;
            color: #1a202c;
            background: #f7fafc;
            outline: none;
            transition: border-color 0.16s ease, box-shadow 0.16s ease, background 0.16s ease;
        }

        textarea {
            min-height: 80px;
            resize: vertical;
        }

        input::placeholder,
        textarea::placeholder {
            color: #a0aec0;
        }

        input:focus,
        textarea:focus {
            border-color: #4f46e5;
            box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.45);
            background: #ffffff;
        }

        .row-2 {
            display: flex;
            gap: 10px;
        }

        .row-2 .input-group {
            flex: 1;
        }

        .hint {
            font-size: 0.78rem;
            color: #a0aec0;
            margin-top: 2px;
        }

        input[type="file"] {
            padding: 7px 8px;
            background: #f7fafc;
            cursor: pointer;
        }

        .footer-bar {
            margin-top: 16px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        .safe-note {
            font-size: 0.78rem;
            color: #718096;
        }

        .btn {
            padding: 11px 18px;
            background: linear-gradient(135deg, #4f46e5, #7c3aed);
            color: #f7fafc;
            font-size: 0.95rem;
            font-weight: 600;
            border: none;
            border-radius: 999px;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            box-shadow: 0 14px 30px rgba(88, 80, 236, 0.35);
            transition: transform 0.12s ease, box-shadow 0.12s ease, filter 0.12s ease;
        }

        .btn span.icon {
            font-size: 1.1rem;
        }

        .btn:hover {
            transform: translateY(-1px);
            box-shadow: 0 18px 36px rgba(88, 80, 236, 0.5);
            filter: brightness(1.04);
        }

        @media (max-width: 780px) {
            .grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 520px) {
            body {
                padding: 16px 10px;
            }
            .container {
                border-radius: 18px;
                padding: 20px 16px 18px;
            }
        }
    </style>
</head>

<body>
<div class="wrapper">
    <div class="back-link">
        ← <a href="home.jsp">Back to home</a>
    </div>

    <div class="container">
        <div class="header">
            <div class="header-title">
                <h2><span class="icon">🏠</span> Add apartment</h2>
                <p>Fill in the details below to list your property and make it visible to interested renters.</p>
            </div>
            <div class="owner-chip">
                Owner ID: <%= userId %>
            </div>
        </div>

        <form action="addApartmentProcess.jsp" method="post" enctype="multipart/form-data">
            <input type="hidden" name="userId" value="<%= userId %>">

            <div class="grid">
                <!-- LEFT COLUMN: Address / Location -->
                <div>
                    <div class="section-title">Location details</div>

                    <div class="input-group">
                        <label>Address <span class="required">*</span></label>
                        <textarea name="address" placeholder="Flat no, building name, landmark" required></textarea>
                    </div>

                    <div class="row-2">
                        <div class="input-group">
                            <label>Area <span class="required">*</span></label>
                            <input type="text" name="area" placeholder="e.g. Vashi" required>
                        </div>
                        <div class="input-group">
                            <label>City <span class="required">*</span></label>
                            <input type="text" name="city" placeholder="e.g. Navi Mumbai" required>
                        </div>
                    </div>

                    <div class="row-2">
                        <div class="input-group">
                            <label>State <span class="required">*</span></label>
                            <input type="text" name="state" placeholder="e.g. Maharashtra" required>
                        </div>
                        <div class="input-group">
                            <label>Pincode <span class="required">*</span></label>
                            <input type="text" name="pincode" placeholder="e.g. 400706" required>
                        </div>
                    </div>
                </div>

                <!-- RIGHT COLUMN: Owner / Rent / Photos -->
                <div>
                    <div class="section-title">Owner & pricing</div>

                    <div class="input-group">
                        <label>Owner name <span class="required">*</span></label>
                        <input type="text" name="ownerName" placeholder="Your full name" required>
                    </div>

                    <div class="input-group">
                        <label>Contact number <span class="required">*</span></label>
                        <input type="text" name="contact" placeholder="+91 XXXXX XXXXX" required>
                    </div>

                    <div class="row-2">
                        <div class="input-group">
                            <label>Monthly rent (&#8377;) <span class="required">*</span></label>
                            <input type="number" name="rent" placeholder="e.g. 8000" required>
                        </div>
                        <div class="input-group">
                            <label>Deposit (&#8377;) <span class="required">*</span></label>
                            <input type="number" name="deposit" placeholder="e.g. 25000" required>
                        </div>
                    </div>

                    <div class="input-group">
                        <label>Apartment photo 1 <span class="required">*</span></label>
                        <input type="file" name="photo1" accept="image/*" required>
                        <div class="hint">Upload a clear front view or living area photo.</div>
                    </div>

                    <div class="input-group">
                        <label>Apartment photo 2 <span class="required">*</span></label>
                        <input type="file" name="photo2" accept="image/*" required>
                        <div class="hint">You can use bedroom, kitchen or balcony photo.</div>
                    </div>

                    <div class="input-group">
                        <label>Required documents <span class="required">*</span></label>
                        <input type="text" name="documents"
                               placeholder="e.g. Aadhaar, PAN, Rent Agreement" required>
                    </div>
                </div>
            </div>

            <div class="footer-bar">
                <div class="safe-note">
                    Your listing will be visible to renters once submitted. You can edit details from your dashboard.
                </div>
                <button type="submit" class="btn">
                    <span class="icon">➕</span> Add apartment
                </button>
            </div>
        </form>
    </div>
</div>
</body>
</html>
