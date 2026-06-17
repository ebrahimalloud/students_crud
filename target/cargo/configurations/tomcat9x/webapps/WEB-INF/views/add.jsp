<%--
    add.jsp - Add Student Form View
    Displays an empty form for creating a new student.
    On submit, the form sends a POST request to the Servlet with action=save.
    The Servlet then calls studentDAO.addStudent() and redirects to the list.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>إضافة طالب جديد</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f0f4f8; font-family: 'Segoe UI', Tahoma, sans-serif; }
        .form-wrapper { max-width: 580px; margin: 60px auto; padding: 0 15px; }
        .card-header { background-color: #1a73e8; color: white; }
    </style>
</head>
<body>
<div class="form-wrapper">
    <div class="card shadow-sm">

        <div class="card-header py-3">
            <h5 class="mb-0">إضافة طالب جديد</h5>
        </div>

        <div class="card-body p-4">

            <%--
                Form submits via POST to the "/students" servlet.
                The hidden "action" field tells the Servlet to call saveStudent().
            --%>
            <form action="students" method="post" novalidate>

                <!-- Hidden field: tells the Servlet this is a "save new student" request -->
                <input type="hidden" name="action" value="save">

                <div class="mb-3">
                    <label class="form-label fw-semibold">الاسم</label>
                    <input type="text" name="firstName" class="form-control"
                           placeholder="أدخل الاسم" required maxlength="100">
                </div>

                <div class="mb-3">
                    <label class="form-label fw-semibold">اللقب</label>
                    <input type="text" name="lastName" class="form-control"
                           placeholder="أدخل اللقب" required maxlength="100">
                </div>

                <div class="mb-3">
                    <label class="form-label fw-semibold">البريد الإلكتروني</label>
                    <input type="email" name="email" class="form-control"
                           placeholder="example@mail.com" required maxlength="150">
                </div>

                <div class="mb-4">
                    <label class="form-label fw-semibold">العمر</label>
                    <input type="number" name="age" class="form-control"
                           placeholder="أدخل العمر" required min="10" max="100">
                </div>

                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary px-4">حفظ</button>
                    <!-- Cancel link goes back to the student list without saving -->
                    <a href="students?action=list" class="btn btn-secondary px-4">إلغاء</a>
                </div>

            </form>
        </div>
    </div>
</div>
</body>
</html>
