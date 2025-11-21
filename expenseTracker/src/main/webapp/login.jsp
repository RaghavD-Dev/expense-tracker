<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - Student Expense Tracker</title>

<!-- Fonts, Bootstrap, Icons -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
    :root {
        --purple: #7C3AED;
        --purple-dark: #6D28D9;
        --bg: #f5f6fc;
        --text-dark: #111827;
        --glass-bg: rgba(255,255,255,0.35);
    }

    body {
        background: linear-gradient(180deg, #fafaff 0%, #f2f3fb 100%);
        font-family: 'Inter', sans-serif;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .login-card {
        width: 420px;
        background: var(--glass-bg);
        padding: 35px;
        border-radius: 20px;
        backdrop-filter: blur(12px);
        border: 1px solid rgba(255,255,255,0.3);
        box-shadow: 0 10px 40px rgba(0,0,0,0.08);
        animation: fadeIn 0.6s ease-out;
    }

    .login-title {
        text-align: center;
        font-weight: 700;
        font-size: 28px;
        margin-bottom: 10px;
        color: var(--text-dark);
    }

    .login-subtitle {
        text-align: center;
        color: #6b7280;
        margin-bottom: 25px;
    }

    .form-control {
        padding: 12px;
        border-radius: 12px;
        border: 1px solid #ddd;
    }

    .btn-login {
        width: 100%;
        padding: 12px;
        border-radius: 12px;
        font-weight: 600;
        background: var(--purple);
        color: white;
        border: none;
        font-size: 16px;
        transition: 0.3s ease;
        box-shadow: 0 5px 20px rgba(124,58,237,0.25);
    }

    .btn-login:hover {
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

    .brand-icon {
        text-align: center;
        font-size: 55px;
        color: var(--purple);
        margin-bottom: 15px;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to   { opacity: 1; transform: translateY(0); }
    }
</style>

</head>

<body>

<div class="login-card">

    <div class="brand-icon">
        <i class="bi bi-person-circle"></i>
    </div>

    <h2 class="login-title">Welcome Back</h2>
    <p class="login-subtitle">Login to continue managing your expenses</p>

    <!-- ERROR MESSAGE -->
    <%
        if (request.getAttribute("error") != null) {
    %>
        <div class="alert alert-danger py-2">
            <%= request.getAttribute("error") %>
        </div>
    <%
        }
    %>

    <!-- LOGIN FORM -->
    <form action="AuthServlet" method="post">
        <input type="hidden" name="action" value="login">

        <div class="mb-3">
            <label class="form-label fw-semibold">Email</label>
            <input required type="email" class="form-control" name="email" placeholder="Enter your email">
        </div>

        <div class="mb-3">
            <label class="form-label fw-semibold">Password</label>
            <input required type="password" class="form-control" name="password" placeholder="Enter password">
        </div>

        <button class="btn-login">Login</button>
    </form>

    <div class="extra-links mt-3">
        Don't have an account? <a href="register.jsp">Register</a>
    </div>

</div>

</body>
</html>
