<%@ page import="java.util.*, com.smart.bean.SessionBean" %>

<!DOCTYPE html>
<html>
<head>
    <title>Training Schedule</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    <style>
        body {
            background: #f5f7fa;
        }

        .table thead {
            background-color: #007bff;
            color: white;
        }

        .card {
            border-radius: 12px;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <div class="card shadow">
        <div class="card-body">

            <h3 class="text-center mb-4">Centralized Training Schedule</h3>

            <div class="table-responsive">
                <table class="table table-striped table-hover">

                    <thead>
                        <tr>
                            <th>Session ID</th>
                            <th>Student Name</th>
                            <th>Branch Location</th>
                            <th>Lesson Type</th>
                            <th>Status</th>
                        </tr>
                    </thead>

                    <tbody>

                        <%
                            List<SessionBean> sessionList =
                                (List<SessionBean>) request.getAttribute("sessionList");

                            if (sessionList != null && !sessionList.isEmpty()) {
                                for (SessionBean s : sessionList) {
                        %>

                        <tr>
                            <td><%= s.getSession_id() %></td>
                            <td><%= s.getStudent_name() %></td>
                            <td><%= s.getBranch_location() %></td>
                            <td><%= s.getLesson_type() %></td>
                            <td>
                                <span class="badge badge-info">
                                    <%= s.getStatus() %>
                                </span>
                            </td>
                        </tr>

                        <%
                                }
                            } else {
                        %>

                        <tr>
                            <td colspan="5" class="text-center text-muted">
                                No sessions found
                            </td>
                        </tr>

                        <%
                            }
                        %>

                    </tbody>

                </table>
            </div>

        </div>
    </div>

</div>

</body>
</html