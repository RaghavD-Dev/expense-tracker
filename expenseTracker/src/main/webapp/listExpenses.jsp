<%@ page import="java.util.*,com.expense.model.*,com.expense.dao.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Session validation
    User u = (User) session.getAttribute("user");
    if (u == null) { response.sendRedirect("login.jsp"); return; }

    ExpenseDAO dao = new ExpenseDAO();
    List<Expense> list = dao.getExpenses(u.getId());
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Expenses • ExpenseTracker</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
    :root {
        --bg:#f6f7fb;
        --card:#ffffff;
        --muted:#6b7280;
        --accent:#7C3AED;
        --accent-dark:#5B21B6;
        --table:#fafafa;
    }
    * { font-family: 'Inter', sans-serif; }

    body {
        margin:0;
        background: var(--bg);
    }

    /* Layout */
    .app { display:flex; }

    /* Sidebar */
    .sidebar {
        width:250px;
        height:100vh;
        background:#fff;
        border-right:1px solid rgba(0,0,0,0.08);
        padding:26px 18px;
        position:sticky;
        top:0;
        box-shadow: 2px 0 18px rgba(0,0,0,0.05);
    }
    .brand {
        display:flex;
        align-items:center;
        gap:10px;
        font-size:20px;
        font-weight:700;
        color:var(--accent);
        margin-bottom:20px;
    }

    .nav-link-custom {
        display:flex;
        gap:12px;
        padding:10px 12px;
        text-decoration:none;
        color:#111827;
        font-weight:600;
        border-radius:10px;
        margin-bottom:6px;
    }

    .nav-link-custom:hover,
    .nav-link-custom.active {
        background:rgba(124,58,237,0.12);
        color:var(--accent);
    }

    /* Main */
    .main {
        flex:1;
        padding:30px;
    }

    /* Header */
    .page-header {
        display:flex;
        justify-content:space-between;
        align-items:center;
        margin-bottom:22px;
    }

    /* Inputs */
    #searchInput {
        border-radius:12px;
        padding:9px 13px;
        border:1px solid #ddd;
        width:260px;
    }

    /* Glass buttons */
    .glass-btn {
        padding:10px 14px;
        border-radius:12px;
        border:1px solid rgba(124,58,237,0.15);
        background:rgba(255,255,255,0.75);
        backdrop-filter:blur(6px);
        font-weight:600;
        display:inline-flex;
        align-items:center;
        gap:8px;
        text-decoration:none;
        color:#111;
    }
    .glass-btn.primary {
        background: linear-gradient(90deg,var(--accent),var(--accent-dark));
        color:white !important;
        border:none;
        box-shadow:0 8px 22px rgba(124,58,237,0.18);
    }

    /* Table */
    .card-pro {
        background:var(--card);
        border-radius:14px;
        padding:0;
        box-shadow:0 6px 26px rgba(0,0,0,0.06);
    }
    table {
        width:100%;
        border-collapse:collapse;
    }
    thead {
        background:#f3f4f6;
        font-weight:600;
    }
    th, td {
        padding:14px;
        font-size:14px;
    }
    tr:hover {
        background:#f9fafb;
        transition:.2s;
    }

    /* category pills */
    .pill {
        padding:6px 10px;
        border-radius:999px;
        font-size:12px;
        color:white;
        font-weight:600;
    }

</style>

</head>
<body>

<div class="app">

    <!-- SIDEBAR -->
    <aside class="sidebar">
        <div class="brand">
            <i class="bi bi-wallet2"></i> ExpenseTracker
        </div>

        <div class="text-muted mb-3" style="font-size:14px;">
            Welcome, <strong><%= u.getName() %></strong>
        </div>

        <a href="DashboardServlet" class="nav-link-custom">
            <i class="bi bi-speedometer2"></i> Dashboard
        </a>

        <a href="listExpenses.jsp" class="nav-link-custom active">
            <i class="bi bi-card-list"></i> Expenses
        </a>

        <a href="date" class="nav-link-custom">
            <i class="bi bi-calendar-event"></i> Important Dates
        </a>

        <a href="LogoutServlet" class="nav-link-custom" style="color:#ef4444;">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>
    </aside>

    <!-- MAIN CONTENT -->
    <main class="main">

        <!-- Page Header -->
        <div class="page-header">
            <h2 style="font-weight:700;">Your Expenses</h2>

            <div class="d-flex gap-2">
                <input id="searchInput" type="text" placeholder="Search expense..." />

                <a href="addExpense.jsp" class="glass-btn primary">
                    <i class="bi bi-plus-circle"></i>
                    Add Expense
                </a>
            </div>
        </div>

        <!-- Expense Table -->
        <div class="card-pro">
            <table id="expenseTable">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Category</th>
                        <th>Amount</th>
                        <th>Date</th>
                        <th>Note</th>
                        <th style="width:150px;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    int i = 1;
                    for (Expense e : list) {
                        String category = e.getCategory();
                        String color = "#6b7280";

                        if (category.equalsIgnoreCase("Food")) color = "#10b981";
                        if (category.equalsIgnoreCase("Travel")) color = "#0ea5e9";
                        if (category.equalsIgnoreCase("Shopping")) color = "#f59e0b";
                        if (category.equalsIgnoreCase("Bills")) color = "#ef4444";
                        if (category.equalsIgnoreCase("Medical")) color = "#6366f1";
                        if (category.equalsIgnoreCase("Rent")) color = "#1f2937";
                %>
                    <tr>
                        <td><%= i++ %></td>

                        <td>
                            <span class="pill" style="background:<%= color %>;">
                                <%= category %>
                            </span>
                        </td>

                        <td>₹ <%= e.getAmount() %></td>
                        <td><%= e.getExpenseDate() %></td>
                        <td><%= e.getNote() %></td>

                        <td>
                            <form action="expense" method="post" style="display:inline;">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="<%= e.getId() %>">
                                <button class="btn btn-sm btn-danger">Delete</button>
                            </form>

                            <form action="editExpense.jsp" method="get" style="display:inline;">
                                <input type="hidden" name="id" value="<%= e.getId() %>">
                                <button class="btn btn-sm btn-warning">Edit</button>
                            </form>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>

        <% if (list.isEmpty()) { %>
            <div class="alert alert-info mt-3">No expenses found. Add one now.</div>
        <% } %>

    </main>
</div>

<!-- Scripts -->
<script>
    const searchInput = document.getElementById("searchInput");
    const rows = document.querySelectorAll("#expenseTable tbody tr");

    searchInput.addEventListener("keyup", () => {
        let val = searchInput.value.toLowerCase();
        rows.forEach(r => {
            r.style.display = r.innerText.toLowerCase().includes(val) ? "" : "none";
        });
    });
</script>

</body>
</html>
