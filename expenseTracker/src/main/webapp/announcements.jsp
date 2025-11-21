<%@ page import="com.expense.model.User" %>
<%
    User u = (User) session.getAttribute("user");
    if (u == null || !"ADMIN".equals(u.getRole())) { 
        response.sendRedirect("login.jsp"); 
        return; 
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Announcements</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f5f6fa;
        }
        .announcement-card {
            border-radius: 15px;
            padding: 25px;
            margin-top: 50px;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="row justify-content-center">
        <div class="col-md-7">

            <div class="card shadow-sm announcement-card">

                <h3 class="mb-3 fw-bold">📢 Send Announcement</h3>

                <!-- SUCCESS MESSAGE -->
                <% if(request.getAttribute("msg") != null) { %>
                    <div class="alert alert-success">
                        <%= request.getAttribute("msg") %>
                    </div>
                <% } %>

                <!-- FORM -->
                <form action="AdminServlet" method="post">

                    <input type="hidden" name="action" value="announce">

                    <!-- MESSAGE BOX -->
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Message</label>
                        <textarea name="message" class="form-control" rows="4" required
                                  placeholder="Write the announcement you want to send..."></textarea>
                    </div>

                    <!-- BUTTONS -->
                    <button class="btn btn-primary px-4">Send</button>
                    <a href="adminDashboard.jsp" class="btn btn-secondary px-4 ms-2">Back</a>

                </form>

            </div>

        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
