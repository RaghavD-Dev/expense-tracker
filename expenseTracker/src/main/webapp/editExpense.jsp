<%@ page import="com.expense.dao.ExpenseDAO,com.expense.model.Expense,com.expense.model.User" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    User u = (User) session.getAttribute("user");
    if (u == null) { 
        response.sendRedirect("login.jsp"); 
        return; 
    }

    String idStr = request.getParameter("id");
    Expense e = null;

    if (idStr != null) {
        ExpenseDAO dao = new ExpenseDAO();
        e = dao.getExpenseById(Integer.parseInt(idStr));
    }

    if (e == null) { 
        response.sendRedirect("listExpenses.jsp"); 
        return; 
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Edit Expense</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f5f6fa;
        }
        .edit-card {
            border-radius: 15px;
            padding: 25px;
            margin-top: 50px;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow-sm edit-card">
                <h3 class="mb-3 fw-bold">✏️ Edit Expense</h3>

                <form action="expense" method="post">

                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="<%= e.getId() %>">

                    <!-- CATEGORY -->
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Category</label>
                        <select name="category" class="form-control" required>
                            <option value="Food"      <%= e.getCategory().equals("Food") ? "selected" : "" %>>Food</option>
                            <option value="Travel"    <%= e.getCategory().equals("Travel") ? "selected" : "" %>>Travel</option>
                            <option value="Shopping"  <%= e.getCategory().equals("Shopping") ? "selected" : "" %>>Shopping</option>
                            <option value="Bills"     <%= e.getCategory().equals("Bills") ? "selected" : "" %>>Bills</option>
                            <option value="Medical"   <%= e.getCategory().equals("Medical") ? "selected" : "" %>>Medical</option>
                            <option value="Rent"      <%= e.getCategory().equals("Rent") ? "selected" : "" %>>Rent</option>
                            <option value="Entertainment" <%= e.getCategory().equals("Entertainment") ? "selected" : "" %>>Entertainment</option>
                            <option value="Other"     <%= e.getCategory().equals("Other") ? "selected" : "" %>>Other</option>
                        </select>
                    </div>

                    <!-- AMOUNT -->
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Amount</label>
                        <input type="number" step="0.01" name="amount" class="form-control"
                               value="<%= e.getAmount() %>" required>
                    </div>

                    <!-- DATE -->
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Date</label>
                        <input type="date" name="expense_date" class="form-control"
                               value="<%= e.getExpenseDate() %>" required>
                    </div>

                    <!-- NOTE -->
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Note (Optional)</label>
                        <textarea name="note" class="form-control" rows="3"><%= e.getNote() %></textarea>
                    </div>

                    <!-- BUTTONS -->
                    <button class="btn btn-primary px-4">Update</button>
                    <a href="listExpenses.jsp" class="btn btn-secondary px-4 ms-2">Cancel</a>

                </form>
            </div>

        </div>
    </div>

</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
