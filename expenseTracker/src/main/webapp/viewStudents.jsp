<%@ page import="java.util.*,com.expense.model.User" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    User admin = (User) session.getAttribute("user");
    if (admin == null || !"ADMIN".equals(admin.getRole())) { 
        response.sendRedirect("login.jsp"); 
        return; 
    }

    List<User> students = (List<User>) request.getAttribute("students");
    if (students == null) students = new ArrayList<>();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Students - Admin Panel</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body { background: #f5f6fa; }
        .badge-role {
            font-size: 12px;
            padding: 6px 10px;
            border-radius: 8px;
        }
        #searchInput { max-width: 260px; }
        .students-card {
            border-radius: 15px;
        }
    </style>
</head>

<body>

<div class="container mt-4">

    <!-- HEADER -->
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="fw-bold">👨‍🎓 Students</h3>

        <div class="d-flex gap-2">
            <input id="searchInput" type="text" class="form-control form-control-sm"
                   placeholder="Search student...">

            <a href="adminDashboard.jsp" class="btn btn-secondary btn-sm">Back</a>
        </div>
    </div>

    <!-- CARD -->
    <div class="card shadow-sm students-card">
        <div class="card-body p-0">

            <table class="table table-hover mb-0" id="studentTable">
                <thead class="table-light">
                <tr>
                    <th>#</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th style="width:140px;">Action</th>
                </tr>
                </thead>

                <tbody>

                <% if (students.isEmpty()) { %>
                    <tr>
                        <td colspan="5" class="text-muted text-center py-3">
                            No students found.
                        </td>
                    </tr>

                <% } else {
                    int i = 1;
                    for(User s : students) { %>

                        <tr>
                            <td><%= i++ %></td>
                            <td><%= s.getName() %></td>
                            <td><%= s.getEmail() %></td>

                            <td>
                                <span class="badge bg-primary badge-role">Student</span>
                            </td>

                            <td>
                                <!-- DELETE STUDENT -->
                                <form action="AdminServlet" method="post" style="display:inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="<%= s.getId() %>">

                                    <button class="btn btn-sm btn-danger"
                                            onclick="return confirm('Delete this student?')">
                                        Delete
                                    </button>
                                </form>
                            </td>
                        </tr>

                <%  }
                } %>

                </tbody>
            </table>

        </div>
    </div>

</div>

<!-- LIVE SEARCH -->
<script>
    const searchInput = document.getElementById("searchInput");
    const rows = document.querySelectorAll("#studentTable tbody tr");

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
