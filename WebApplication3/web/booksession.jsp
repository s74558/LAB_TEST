<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Book Session</title>

    <!-- Bootstrap CSS (fixed link) -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    <style>
        body {
            background: #f5f7fa;
        }

        .card {
            border-radius: 12px;
        }

        .form-control {
            border-radius: 8px;
        }

        .btn-primary {
            border-radius: 8px;
        }
    </style>
</head>

<body>

<div class="container mt-5">
    <div class="row justify-content-center">

        <div class="col-md-6">

            <div class="card shadow">
                <div class="card-body">

                    <h3 class="text-center mb-4">Book Training Session</h3>

                    <form method="POST" action="BookSessionServlet">

                        <div class="form-group">
                            <label>Student Name</label>
                            <input type="text" name="student_name" class="form-control" required>
                        </div>

                        <div class="form-group">
                            <label>Branch Location</label>
                            <input type="text" name="branch_location" class="form-control" required>
                        </div>

                        <div class="form-group">
                            <label>Lesson Type</label>
                            <input type="text" name="lesson_type" class="form-control" required>
                        </div>

                        <button type="submit" class="btn btn-primary btn-block">
                            Book Session
                        </button>

                    </form>

                </div>
            </div>

        </div>

    </div>
</div>

</body>
</html>