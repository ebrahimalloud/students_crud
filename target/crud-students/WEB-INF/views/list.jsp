<%--
    list.jsp - Student List View
    Displays all students in a table.
    The Servlet puts the list in request scope as "students" before forwarding here.
    We use JSTL (c:forEach, c:choose) to loop and display the data.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>إدارة الطلاب</title>
    <!-- Bootstrap 5 for styling — loaded from CDN, no download needed -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f0f4f8; font-family: 'Segoe UI', Tahoma, sans-serif; }
        .page-wrapper { max-width: 950px; margin: 40px auto; padding: 0 15px; }
        .header-bar { background: #1a73e8; color: white; border-radius: 10px 10px 0 0; padding: 18px 24px; }
        .table thead th { background-color: #e8f0fe; color: #1a73e8; }
        .btn-sm { min-width: 70px; }
    </style>
</head>
<body>
<div class="page-wrapper">

    <%-- ===== Page Header ===== --%>
    <div class="header-bar d-flex justify-content-between align-items-center">
        <h4 class="mb-0">&#x1F393; نظام إدارة الطلاب</h4>
        <%-- Link to the add-student page --%>
        <a href="students?action=add" class="btn btn-light fw-bold">+ إضافة طالب</a>
    </div>

    <%-- ===== Student Table ===== --%>
    <div class="card border-0 shadow-sm rounded-bottom">
        <div class="card-body p-0">
            <table class="table table-hover table-bordered mb-0 text-center align-middle">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>الاسم</th>
                        <th>اللقب</th>
                        <th>البريد الإلكتروني</th>
                        <th>العمر</th>
                        <th>الإجراءات</th>
                    </tr>
                </thead>
                <tbody>

                    <%-- c:choose = if/else in JSTL --%>
                    <c:choose>

                        <%-- Case: no students in the database --%>
                        <c:when test="${empty students}">
                            <tr>
                                <td colspan="6" class="text-muted py-5 fs-5">
                                    لا يوجد طلاب مسجلون بعد.
                                </td>
                            </tr>
                        </c:when>

                        <%-- Case: students exist — loop through the list --%>
                        <c:otherwise>
                            <%-- c:forEach loops over the "students" list set by the Servlet --%>
                            <c:forEach var="student" items="${students}" varStatus="loop">
                                <tr>
                                    <%-- varStatus.count gives a 1-based row counter --%>
                                    <td class="text-muted">${loop.count}</td>
                                    <td><strong>${student.firstName}</strong></td>
                                    <td>${student.lastName}</td>
                                    <td class="text-muted">${student.email}</td>
                                    <td>${student.age}</td>
                                    <td>
                                        <%-- Edit button: passes the student ID to the Servlet --%>
                                        <a href="students?action=edit&id=${student.id}"
                                           class="btn btn-warning btn-sm me-1">تعديل</a>

                                        <%-- Delete button: asks for confirmation before deleting --%>
                                        <a href="students?action=delete&id=${student.id}"
                                           class="btn btn-danger btn-sm"
                                           onclick="return confirm('هل أنت متأكد من حذف هذا الطالب؟')">
                                            حذف
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>

                    </c:choose>
                </tbody>
            </table>
        </div>

        <%-- Footer showing total student count --%>
        <div class="card-footer text-muted text-start small">
            إجمالي الطلاب: <strong>${students.size()}</strong>
        </div>
    </div>

</div>
</body>
</html>
