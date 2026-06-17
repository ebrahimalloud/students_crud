<%--
    edit.jsp - Edit Student Form View
    Displays a pre-filled form with the selected student's existing data.
    The Servlet loads the student from the DB and puts it in request scope as "student".
    We access its fields using EL (Expression Language): ${student.firstName}, etc.
    On submit, the form POSTs to the Servlet with action=update.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>تعديل بيانات الطالب</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f0f4f8; font-family: 'Segoe UI', Tahoma, sans-serif; }
        .form-wrapper { max-width: 580px; margin: 60px auto; padding: 0 15px; }
        .card-header { background-color: #f9ab00; color: #212121; }
    </style>
</head>
<body>
<div class="form-wrapper">
    <div class="card shadow-sm">

        <div class="card-header py-3">
            <h5 class="mb-0">تعديل بيانات الطالب</h5>
        </div>

        <div class="card-body p-4">

            <%--
                Form submits via POST to the "/students" servlet.
                Hidden fields carry the action ("update") and the student's ID
                so the Servlet knows which record to update in the database.
            --%>
            <form action="students" method="post">

                <!-- Tells the Servlet this is an "update existing student" request -->
                <input type="hidden" name="action" value="update">

                <!-- The student's ID — needed by the SQL UPDATE WHERE id=? -->
                <input type="hidden" name="id" value="${student.id}">

                <div class="mb-3">
                    <label class="form-label fw-semibold">الاسم</label>
                    <%-- value="${student.firstName}" pre-fills the field with current data --%>
                    <input type="text" name="firstName" class="form-control"
                           value="${student.firstName}" required maxlength="100">
                </div>

                <div class="mb-3">
                    <label class="form-label fw-semibold">اللقب</label>
                    <input type="text" name="lastName" class="form-control"
                           value="${student.lastName}" required maxlength="100">
                </div>

                <div class="mb-3">
                    <label class="form-label fw-semibold">البريد الإلكتروني</label>
                    <input type="email" name="email" class="form-control"
                           value="${student.email}" required maxlength="150">
                </div>

                <div class="mb-4">
                    <label class="form-label fw-semibold">العمر</label>
                    <input type="number" name="age" class="form-control"
                           value="${student.age}" required min="10" max="100">
                </div>

                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-warning px-4">تحديث</button>
                    <!-- Cancel goes back to the list without saving any changes -->
                    <a href="students?action=list" class="btn btn-secondary px-4">إلغاء</a>
                </div>

            </form>
        </div>
    </div>
</div>
</body>
</html>
