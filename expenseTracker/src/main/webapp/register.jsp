<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register - Student Expense Tracker</title>

<!-- Fonts, Bootstrap, Icons -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
    :root {
        --purple: #7C3AED;
        --purple-dark: #6D28D9;
        --glass: rgba(255,255,255,0.35);
        --gray: #6b7280;
        --text-dark: #111827;
    }

    body {
        background: linear-gradient(to bottom, #f7f8fc 0%, #eef1f6 100%);
        font-family: 'Inter', sans-serif;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .register-card {
        width: 460px;
        background: var(--glass);
        padding: 35px;
        border-radius: 20px;
        backdrop-filter: blur(12px);
        border: 1px solid rgba(255,255,255,0.3);
        box-shadow: 0 10px 40px rgba(0,0,0,0.08);
        animation: fadeIn 0.6s ease-out;
    }

    .brand-icon {
        text-align: center;
        font-size: 60px;
        color: var(--purple);
        margin-bottom: 10px;
    }

    .title {
        text-align: center;
        font-size: 28px;
        font-weight: 700;
        color: var(--text-dark);
    }

    .subtitle {
        text-align: center;
        color: var(--gray);
        margin-bottom: 25px;
    }

    .form-control {
        padding: 12px;
        border-radius: 12px;
        border: 1px solid #ddd;
    }

    .btn-register {
        width: 100%;
        padding: 12px;
        border-radius: 12px;
        font-weight: 600;
        background: var(--purple);
        color: white;
        border: none;
        transition: 0.3s ease;
        box-shadow: 0 5px 20px rgba(124,58,237,0.25);
    }

    .btn-register:hover {
        transform: translateY(-3px);
        background: var(--purple-dark);
    }

    .extra-links {
        margin-top: 15px;
        text-align: center;
        font-size: 15px;
    }

    .extra-links a {
        color: var(--purple);
        text-decoration: none;
        font-weight: 600;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to   { opacity: 1; transform: translateY(0); }
    }
</style>

</head>

<body>

<div class="register-card">

    <div class="brand-icon">
        <i class="bi bi-person-plus-fill"></i>
    </div>

    <h2 class="title">Create Account</h2>
    <p class="subtitle">Join us and take control of your expenses</p>

    <!-- SUCCESS / ERROR MESSAGE -->
    <%
        if (request.getAttribute("error") != null) {
    %>
        <div class="alert alert-danger py-2">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form action="AuthServlet" method="post">
        <input type="hidden" name="action" value="register">

        <!-- Full Name -->
        <div class="mb-3">
            <label class="form-label fw-semibold">Full Name</label>
            <input required type="text" class="form-control" name="name" placeholder="Enter your full name">
        </div>

        <!-- Email -->
        <div class="mb-3">
            <label class="form-label fw-semibold">Email</label>
            <input required type="email" class="form-control" name="email" placeholder="Enter your email">
        </div>

        <!-- Password -->
        <div class="mb-3">
            <label class="form-label fw-semibold">Password</label>
            <input required type="password" class="form-control" name="password" placeholder="Enter password">
        </div>

        <!-- Role -->
        <div class="mb-3">
            <label class="form-label fw-semibold">Account Type</label>
            <select class="form-control" name="role">
                <option value="STUDENT">Student</option>
                <option value="ADMIN">Admin</option>
            </select>
        </div>

        <button class="btn-register mt-3">Create Account</button>
    </form>

    <div class="extra-links mt-3">
        Already have an account? <a href="login.jsp">Login</a>
    </div>

</div>

</body>
</html>
