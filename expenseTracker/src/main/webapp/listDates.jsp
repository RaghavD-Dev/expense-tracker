<%@ page import="java.util.*,com.expense.model.ImportantDate,com.expense.model.User" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    User u = (User) session.getAttribute("user");
    if (u == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<ImportantDate> dates = (List<ImportantDate>) request.getAttribute("dates");
    if (dates == null) dates = new ArrayList<>();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Important Dates - Expense Tracker</title>

    <!-- BOOTSTRAP + ICONS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: #f0f2f7;
            font-family: 'Inter', sans-serif;
        }

        .navbar {
            background: #fff;
            padding: 14px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.1);
        }

        .date-table-card {
            background: #fff;
            border-radius: 16px;
            padding: 20px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.08);
            animation: fadeIn .5s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        .table-hover tbody tr:hover {
            background: #f9faff;
            transform: scale(1.01);
            transition: .2s;
        }

        .btn-add {
            border-radius: 12px;
            font-weight: 600;
        }

        #searchInput {
            max-width: 260px;
            border-radius: 10px;
        }

        .badge {
            padding: 6px 10px;
            border-radius: 8px;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="DashboardServlet">
            <i class="bi bi-wallet2"></i> ExpenseTracker
        </a>

        <ul class="navbar-nav ms-auto">
            <li class="nav-item">
                <a class="nav-link fw-semibold" href="listExpenses.jsp">Expenses</a>
            </li>
            <li class="nav-item">
                <a class="nav-link fw-semibold text-primary" href="#">Important Dates</a>
            </li>
            <li class="nav-item">
                <a class="nav-link-custom" href="LogoutServlet" style="color:#ef4444;"><i class="bi bi-box-arrow-right"></i> Logout</a>
            </li>
        </ul>
    </div>
</nav>


<!-- MAIN CONTENT -->
<div class="container mt-4">

    <!-- HEADER BAR -->
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="fw-bold">📅 Important Dates</h3>

        <div class="d-flex gap-2">
            <input id="searchInput" type="text" class="form-control form-control-sm"
                   placeholder="🔍 Search...">
            <a href="addDate.jsp" class="btn btn-primary btn-sm btn-add">
                <i class="bi bi-calendar-plus"></i> Add Date
            </a>
        </div>
    </div>

    <!-- DATE TABLE -->
    <div class="date-table-card">

        <table class="table table-hover" id="dateTable">
            <thead class="table-light">
                <tr>
                    <th>Title</th>
                    <th>Due Date</th>
                    <th>Notify Before</th>
                    <th>Type</th>
                    <th style="width:130px;">Action</th>
                </tr>
            </thead>

            <tbody>

            <% if (dates.isEmpty()) { %>

                <tr>
                    <td colspan="5" class="text-center text-muted py-3">
                        No important dates added yet.
                    </td>
                </tr>

            <% } else {
                for (ImportantDate d : dates) {

                    String type = d.getType();
                    String badgeClass = "bg-secondary";

                    if (type.equalsIgnoreCase("Bill")) badgeClass = "bg-danger";
                    if (type.equalsIgnoreCase("Exam")) badgeClass = "bg-primary";
                    if (type.equalsIgnoreCase("Rent")) badgeClass = "bg-dark";
                    if (type.equalsIgnoreCase("Fee")) badgeClass = "bg-warning";
                    if (type.equalsIgnoreCase("Task")) badgeClass = "bg-success";
                    if (type.equalsIgnoreCase("Other")) badgeClass = "bg-info";
            %>

                <tr>
                    <td><%= d.getTitle() %></td>
                    <td><%= d.getDueDate() %></td>
                    <td><%= d.getNotifyBefore() %> days</td>

                    <td>
                        <span class="badge <%= badgeClass %> text-light">
                            <%= d.getType() %>
                        </span>
                    </td>

                    <td>
                        <form action="date" method="post" class="d-inline">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="id" value="<%= d.getId() %>">

                            <button class="btn btn-danger btn-sm">
                                <i class="bi bi-trash"></i> Delete
                            </button>
                        </form>
                    </td>
                </tr>

            <% } } %>

            </tbody>
        </table>

    </div>
</div>


<!-- SEARCH FUNCTION -->
<script>
    const searchInput = document.getElementById("searchInput");
    const rows = document.querySelectorAll("#dateTable tbody tr");

    searchInput.addEventListener("keyup", function () {
        let value = this.value.toLowerCase();
        rows.forEach(row => {
            row.style.display = row.innerText.toLowerCase().includes(value) ? "" : "none";
        });
    });
</script>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
