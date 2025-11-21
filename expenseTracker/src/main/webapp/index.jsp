<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Expense Tracker</title>

<!-- Fonts + Icons + Bootstrap -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
    :root {
        --bg: #f5f6fc;
        --purple: #7C3AED;
        --purple-light: #ede9fe;
        --text-dark: #111827;
        --text-muted: #6b7280;
    }

    body {
        background: linear-gradient(180deg, #fafaff 0%, #f2f3fb 100%);
        font-family: "Inter", sans-serif;
        min-height: 100vh;
        color: var(--text-dark);
        overflow-x: hidden;
    }

    /* Hero Section */
    .hero {
        text-align: center;
        margin-top: 90px;
        margin-bottom: 50px;
        animation: fadeIn 0.7s ease-out;
    }

    .brand-icon {
        font-size: 80px;
        color: var(--purple);
        background: white;
        padding: 25px;
        border-radius: 30px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.08);
    }

    .hero-title {
        margin-top: 25px;
        font-size: 42px;
        font-weight: 700;
    }

    .hero-subtitle {
        margin-top: 12px;
        font-size: 18px;
        color: var(--text-muted);
        line-height: 28px;
    }

    /* Glass Buttons */
    .glass-btn {
        padding: 12px 32px;
        border-radius: 14px;
        font-size: 17px;
        font-weight: 600;
        border: none;
        transition: 0.3s ease;
        box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        backdrop-filter: blur(8px);
    }

    .glass-btn.dark {
        background: linear-gradient(90deg, var(--purple), #6d28d9);
        color: white;
    }

    .glass-btn.outline {
        background: rgba(255,255,255,0.6);
        border: 1px solid rgba(124,58,237,0.25);
        color: var(--purple);
    }

    .glass-btn:hover {
        transform: translateY(-5px);
        box-shadow: 0 14px 35px rgba(0,0,0,0.12);
    }

    /* Feature Cards */
    .feature-card {
        background: white;
        padding: 28px;
        border-radius: 18px;
        text-align: center;
        box-shadow: 0 8px 30px rgba(0,0,0,0.06);
        transition: 0.3s ease;
        animation: fadeInUp 0.7s ease;
    }

    .feature-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 16px 35px rgba(0,0,0,0.10);
    }

    .feature-card i {
        font-size: 45px;
        color: var(--purple);
        margin-bottom: 15px;
    }

    .feature-card h5 {
        font-weight: 700;
        margin-bottom: 10px;
        font-size: 18px;
    }

    .feature-card p {
        color: var(--text-muted);
        font-size: 15px;
    }

    /* Animations */
    @keyframes fadeInUp {
        from { opacity: 0; transform: translateY(20px); }
        to   { opacity: 1; transform: translateY(0); }
    }
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to   { opacity: 1; transform: translateY(0); }
    }
</style>

</head>

<body>

<div class="container">

    <!-- Hero Section -->
    <div class="hero">
        <div class="brand-icon">
            <i class="bi bi-wallet2"></i>
        </div>

        <h1 class="hero-title">Student Expense Tracker</h1>
        <p class="hero-subtitle">
            Manage your monthly spending, track expenses, and stay ahead of bills & deadlines.<br>
            Smart budgeting made simple and modern — built for students.
        </p>

        <div class="mt-4">
            <a href="register.jsp" class="glass-btn dark mx-2">Get Started</a>
            <a href="login.jsp" class="glass-btn outline mx-2">Sign In</a>
        </div>
    </div>

    <!-- Feature Cards -->
    <div class="row g-4 mt-4">

        <div class="col-md-3">
            <div class="feature-card">
                <i class="bi bi-graph-up"></i>
                <h5>Track Expenses</h5>
                <p>Log your daily spending with multiple categories to stay organized.</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="feature-card">
                <i class="bi bi-wallet2"></i>
                <h5>Smart Budgeting</h5>
                <p>Set monthly budgets and watch your spending in real-time.</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="feature-card">
                <i class="bi bi-calendar2-event"></i>
                <h5>Reminders</h5>
                <p>Never miss rent, bills, exam fees or deadlines again.</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="feature-card">
                <i class="bi bi-bar-chart"></i>
                <h5>Visual Reports</h5>
                <p>Clean charts and exports to analyze your spending habits.</p>
            </div>
        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>
