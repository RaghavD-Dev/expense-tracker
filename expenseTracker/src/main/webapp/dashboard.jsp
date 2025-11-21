<%@ page import="java.util.*,com.expense.model.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    /* --------------------------------------------
       Prevent cache issues (mandatory after logout)
    ---------------------------------------------*/
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
    response.setHeader("Pragma","no-cache");
    response.setDateHeader("Expires", 0);

    /* --------------------------------------------
       User session validation (NO duplicate session)
    ---------------------------------------------*/
    User u = (User) session.getAttribute("user");
    if (u == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    /* --------------------------------------------
       Load values safely
    ---------------------------------------------*/
    Double totalSpent = (Double) request.getAttribute("totalSpent");
    Double monthlyBudget = (Double) request.getAttribute("monthlyBudget");
    Double remainingBudget = (Double) request.getAttribute("remainingBudget");
    String suggestion = (String) request.getAttribute("suggestion");

    if (totalSpent == null) totalSpent = 0.0;
    if (monthlyBudget == null) monthlyBudget = 0.0;
    if (remainingBudget == null) remainingBudget = 0.0;
    if (suggestion == null) suggestion = "";

    List<Expense> expenses = (List<Expense>) request.getAttribute("expenses");
    if (expenses == null) expenses = new ArrayList<>();

    List<ImportantDate> importantDates = (List<ImportantDate>) request.getAttribute("importantDates");
    if (importantDates == null) importantDates = new ArrayList<>();

    int budgetUsedPercent = monthlyBudget > 0 ? (int)((totalSpent / monthlyBudget) * 100) : 0;
    if (budgetUsedPercent < 0) budgetUsedPercent = 0;
    if (budgetUsedPercent > 100) budgetUsedPercent = 100;

    String progressColor = budgetUsedPercent < 50 ? "#7C3AED"
                         : budgetUsedPercent < 80 ? "#F59E0B"
                         : "#EF4444";
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8" />
<title>Dashboard • ExpenseTracker</title>

<!-- Fonts & CSS -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
    :root {
        --bg:#f6f7fb;
        --card:#ffffff;
        --muted:#6b7280;
        --accent:#7C3AED;
        --accent-dark:#5B21B6;
        --glass: rgba(255,255,255,0.72);
    }
    body {
        font-family: 'Inter', sans-serif;
        background: linear-gradient(180deg,#fbfbfe 0%,var(--bg) 100%);
        margin: 0;
    }

    /* Layout */
    .app { display:flex; min-height:100vh; }

    /* Sidebar */
    .sidebar {
        width:250px;
        background:#ffffff;
        border-right:1px solid rgba(0,0,0,0.06);
        padding:24px 15px;
        box-shadow:2px 0 18px rgba(0,0,0,0.05);
    }
    .brand { font-size:20px; font-weight:700; color:var(--accent); margin-bottom:25px; display:flex; gap:10px; }

    .nav-link-custom {
        display:flex;
        gap:12px;
        padding:10px 12px;
        margin-bottom:6px;
        border-radius:10px;
        text-decoration:none;
        font-weight:600;
        color:#0f172a;
    }
    .nav-link-custom:hover,
    .nav-link-custom.active {
        background: rgba(124,58,237,0.1);
        color:var(--accent);
    }

    /* Main section */
    .main {
        flex:1;
        padding:28px;
    }

    /* Cards */
    .cards {
        display:grid;
        grid-template-columns:repeat(3,1fr);
        gap:20px;
    }
    @media(max-width:992px){ .cards{grid-template-columns:1fr;} }

    .card-pro {
        background:var(--card);
        border-radius:14px;
        padding:22px;
        box-shadow:0 5px 25px rgba(0,0,0,0.06);
    }

    .kpi-title { color:var(--muted); font-size:14px; }
    .kpi-value { font-size:26px; font-weight:700; }

    .progress-track { height:10px; background:#e5e7eb; border-radius:999px; }
    .progress-fill { height:10px; border-radius:999px; }

    /* Glass buttons */
    .glass-btn {
        padding:10px 14px;
        border-radius:12px;
        border:1px solid rgba(124,58,237,0.1);
        background:var(--glass);
        backdrop-filter:blur(6px);
        font-weight:600;
        display:inline-flex;
        align-items:center;
        gap:8px;
    }
    .glass-btn.primary {
        background:linear-gradient(90deg, var(--accent), var(--accent-dark));
        color:white;
        border:none;
        box-shadow:0 4px 20px rgba(124,58,237,0.18);
    }

    /* Lists */
    .list-item {
        padding:10px;
        border-radius:12px;
        background:#fff;
        border:1px solid #eee;
        display:flex;
        justify-content:space-between;
        margin-bottom:10px;
    }
</style>

</head>

<body>

<div class="app">

<!-- SIDEBAR -->
<div class="sidebar">
    <div class="brand">
        <i class="bi bi-wallet2"></i> ExpenseTracker
    </div>

    <div style="margin-bottom:20px;color:var(--muted); font-size:14px;">
        Hello, <strong><%= u.getName() %></strong>
    </div>

    <a class="nav-link-custom active" href="DashboardServlet"><i class="bi bi-speedometer2"></i> Dashboard</a>
    <a class="nav-link-custom" href="listExpenses.jsp"><i class="bi bi-card-list"></i> Expenses</a>
    <a class="nav-link-custom" href="date"><i class="bi bi-calendar-event"></i> Important Dates</a>
    <a class="nav-link-custom" href="LogoutServlet" style="color:#ef4444;"><i class="bi bi-box-arrow-right"></i> Logout</a>
</div>

<!-- MAIN -->
<div class="main">

    <!-- Top Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 style="font-weight:700">Dashboard</h2>

        <div class="d-flex gap-2">
            <a href="ExportServlet?type=pdf" class="glass-btn"><i class="bi bi-file-earmark-pdf"></i> PDF</a>
            <a href="ExportServlet?type=excel" class="glass-btn"><i class="bi bi-file-earmark-excel"></i> Excel</a>
        </div>
    </div>

    <!-- KPI CARDS -->
    <div class="cards">

        <!-- Total Spent -->
        <div class="card-pro">
            <div class="kpi-title">Total Spent</div>
            <div class="kpi-value text-danger">₹ <%= totalSpent %></div>
            <div class="mt-2 text-muted small">This month's total expenses.</div>
        </div>

        <!-- Budget -->
        <div class="card-pro">
            <div class="kpi-title">Monthly Budget</div>
            <div class="kpi-value" style="color:var(--accent)">₹ <%= monthlyBudget %></div>
            <div class="text-muted small">Remaining: <b>₹ <%= remainingBudget %></b></div>

            <div class="progress-track mt-3">
                <div class="progress-fill" style="width:<%= budgetUsedPercent %>%;background:<%= progressColor %>;"></div>
            </div>

            <form method="post" action="budget" class="d-flex gap-2 mt-3">
                <input type="number" step="0.01" name="amount" value="<%= monthlyBudget %>" class="form-control" />
                <button class="glass-btn primary" type="submit">Save</button>
            </form>

            <div class="mt-2 text-muted small"><%= suggestion %></div>
        </div>

        <!-- Important Dates -->
        <div class="card-pro">
            <div class="d-flex justify-content-between">
                <div>
                    <div class="kpi-title">Upcoming Dates</div>
                    <div class="text-muted small">Next 7 days</div>
                </div>
                <a href="addDate.jsp" class="glass-btn" style="padding:6px 10px;"><i class="bi bi-plus-lg"></i></a>
            </div>

            <div class="mt-3" style="max-height:160px;overflow:auto;">
                <% if (importantDates.isEmpty()) { %>
                    <div class="text-muted small">No upcoming dates</div>
                <% } else {
                    for (ImportantDate d : importantDates) { %>
                        <div class="list-item">
                            <div>
                                <b><%= d.getTitle() %></b><br>
                                <span class="text-muted small"><%= d.getDueDate() %></span>
                            </div>
                            <span class="badge bg-primary"><%= d.getType() %></span>
                        </div>
                <% } } %>
            </div>
        </div>

    </div>

    <!-- SECOND ROW (Charts + Recent Expenses) -->
    <div class="row mt-4" style="display:grid;grid-template-columns:2fr 1fr;gap:20px;">

        <!-- Chart -->
        <div class="card-pro">
            <div class="d-flex justify-content-between">
                <div><div class="kpi-title">Spending Trend</div></div>
                <div class="text-muted small">This month</div>
            </div>
            <canvas id="trendChart" style="height:220px;"></canvas>
        </div>

        <!-- Recent Expenses -->
        <div class="card-pro">
            <div class="d-flex justify-content-between">
                <div>
                    <div class="kpi-title">Recent Expenses</div>
                </div>
                <a href="listExpenses.jsp" class="text-muted small">View all</a>
            </div>

            <div style="max-height:250px;overflow:auto;margin-top:8px;">
                <% if (expenses.isEmpty()) { %>
                    <div class="text-muted small mt-2">No recent expenses</div>
                <% } else {
                    for (Expense e : expenses) { %>
                        <div class="list-item">
                            <div>
                                <b><%= e.getCategory() %></b><br>
                                <span class="text-muted small"><%= e.getNote() %></span>
                            </div>
                            <div style="text-align:right">
                                ₹ <%= e.getAmount() %><br>
                                <span class="text-muted small"><%= e.getExpenseDate() %></span>
                            </div>
                        </div>
                <% } } %>
            </div>
        </div>

    </div>

</div>
</div>

<!-- Chart.js -->
<script>
const ctx = document.getElementById('trendChart').getContext('2d');
new Chart(ctx, {
    type: 'line',
    data: {
        labels: ["Week1","Week2","Week3","Week4"],
        datasets: [{
            label: "Spending",
            data: [400,800,600,1200],
            borderColor: "#7C3AED",
            borderWidth: 3,
            tension: .35
        }]
    },
    options: {
        plugins:{legend:{display:false}},
        scales:{
            y:{ticks:{color:"#6b7280"}},
            x:{ticks:{color:"#6b7280"}}
        }
    }
});
</script>

</body>
</html>
