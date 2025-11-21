<%@ page import="com.expense.model.User" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    User u = (User) session.getAttribute("user");
    if (u == null) { 
        response.sendRedirect("login.jsp"); 
        return; 
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Important Date • ExpenseTracker</title>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"/>

    <style>
        :root {
            --accent: #7C3AED;
            --accent-dark: #6D28D9;
            --bg: #f6f7fb;
        }

        body {
            background: var(--bg);
            font-family: 'Inter', sans-serif;
        }

        .page {
            max-width: 750px;
            margin: 60px auto;
            padding: 20px;
        }

        .card-pro {
            background: #fff;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 10px 35px rgba(0,0,0,0.06);
        }

        h3 {
            font-weight:700;
        }

        .form-label {
            font-weight:600;
        }

        .glass-btn {
            padding: 11px 18px;
            border-radius: 12px;
            border: 1px solid rgba(124,58,237,0.12);
            background: linear-gradient(180deg,rgba(255,255,255,0.9),rgba(255,255,255,0.75));
            font-weight:600;
            display:inline-flex;
            align-items:center;
            gap:6px;
            text-decoration:none;
        }

        .glass-btn.primary {
            background: linear-gradient(90deg,var(--accent),var(--accent-dark));
            border:none;
            color:white;
            box-shadow:0 10px 28px rgba(124,58,237,0.2);
        }

        .glass-btn:hover {
            transform: translateY(-3px);
            transition: 0.2s ease;
        }
    </style>
</head>

<body>

<div class="page">

    <div class="card-pro">
        <h3 class="mb-4">
            <i class="bi bi-calendar2-plus text-warning"></i> Add Important Date
        </h3>

        <form action="date" method="post">
            <input type="hidden" name="action" value="add">

            <!-- TITLE -->
            <div class="mb-3">
                <label class="form-label">Title</label>
                <input type="text" name="title" class="form-control" style="border-radius:12px;"
                       placeholder="Eg: College Fee, Exam, Rent Due" required>
            </div>

            <!-- DUE DATE -->
            <div class="mb-3">
                <label class="form-label">Due Date</label>
                <input type="date" name="due_date" id="dateField" class="form-control" style="border-radius:12px;" required>
            </div>

            <!-- NOTIFY BEFORE -->
            <div class="mb-3">
                <label class="form-label">Notify Before (Days)</label>
                <input type="number" name="notify_before" class="form-control" style="border-radius:12px;" 
                       placeholder="Eg: 3" required>
            </div>

            <!-- TYPE -->
            <div class="mb-3">
                <label class="form-label">Type</label>
                <select name="type" class="form-control" style="border-radius:12px;">
                    <option>Bill</option>
                    <option>Exam</option>
                    <option>Rent</option>
                    <option>Fee</option>
                    <option>Task</option>
                    <option>Other</option>
                </select>
            </div>

            <!-- BUTTONS -->
            <div class="d-flex justify-content-between mt-4">
                <a href="listDates.jsp" class="glass-btn">
                    <i class="bi bi-arrow-left-circle"></i> Cancel
                </a>

                <button class="glass-btn primary" type="submit">
                    <i class="bi bi-check-circle"></i> Save Date
                </button>
            </div>
        </form>

    </div>

</div>

<script>
    document.getElementById("dateField").valueAsDate = new Date();
</script>

</body>
</html>
