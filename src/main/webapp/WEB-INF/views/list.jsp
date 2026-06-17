<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>إدارة الطلاب</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Cairo:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { font-family: 'Cairo', sans-serif; }
    </style>
</head>
<body class="min-h-screen bg-gradient-to-br from-slate-100 to-blue-50">

<div class="max-w-5xl mx-auto px-4 py-10">

    <div class="bg-gradient-to-l from-blue-700 to-blue-900 rounded-2xl shadow-lg p-6 mb-6 flex items-center justify-between">
        <div class="flex items-center gap-4">
            <div class="bg-white/20 rounded-xl p-3 text-3xl">&#x1F393;</div>
            <div>
                <h1 class="text-2xl font-bold text-white">نظام إدارة الطلاب</h1>
                <p class="text-blue-200 text-sm mt-0.5">إدارة وتتبع بيانات الطلاب</p>
            </div>
        </div>
        <a href="students?action=add"
           class="bg-white text-blue-700 font-bold px-5 py-2.5 rounded-xl shadow hover:bg-blue-50 transition-colors duration-200 flex items-center gap-1.5 text-sm">
            <span class="text-lg leading-none">+</span> إضافة طالب
        </a>
    </div>

    <div class="bg-white rounded-2xl shadow-md overflow-hidden">
        <table class="w-full text-center">
            <thead>
                <tr class="bg-blue-50 border-b-2 border-blue-100">
                    <th class="py-4 px-4 text-blue-700 font-semibold text-sm tracking-wide">#</th>
                    <th class="py-4 px-4 text-blue-700 font-semibold text-sm tracking-wide">الاسم</th>
                    <th class="py-4 px-4 text-blue-700 font-semibold text-sm tracking-wide">اللقب</th>
                    <th class="py-4 px-4 text-blue-700 font-semibold text-sm tracking-wide">البريد الإلكتروني</th>
                    <th class="py-4 px-4 text-blue-700 font-semibold text-sm tracking-wide">العمر</th>
                    <th class="py-4 px-4 text-blue-700 font-semibold text-sm tracking-wide">الإجراءات</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty students}">
                        <tr>
                            <td colspan="6" class="py-24 text-slate-400">
                                <div class="flex flex-col items-center gap-3">
                                    <span class="text-6xl opacity-40">&#x1F4CB;</span>
                                    <p class="text-lg font-semibold text-slate-400">لا يوجد طلاب مسجلون بعد.</p>
                                    <a href="students?action=add" class="mt-2 text-blue-500 hover:text-blue-700 text-sm font-medium underline underline-offset-2">
                                        أضف أول طالب الآن
                                    </a>
                                </div>
                            </td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="student" items="${students}" varStatus="loop">
                            <tr class="border-b border-slate-100 hover:bg-blue-50/50 transition-colors duration-150">
                                <td class="py-4 px-4 text-slate-400 font-medium text-sm">${loop.count}</td>
                                <td class="py-4 px-4 font-bold text-slate-700">${student.firstName}</td>
                                <td class="py-4 px-4 text-slate-600">${student.lastName}</td>
                                <td class="py-4 px-4 text-slate-400 text-sm">${student.email}</td>
                                <td class="py-4 px-4">
                                    <span class="inline-block bg-blue-100 text-blue-700 font-semibold px-3 py-1 rounded-full text-sm">
                                        ${student.age}
                                    </span>
                                </td>
                                <td class="py-4 px-4">
                                    <div class="flex items-center justify-center gap-2">
                                        <a href="students?action=edit&id=${student.id}"
                                           class="bg-amber-400 hover:bg-amber-500 text-white font-semibold px-4 py-1.5 rounded-lg text-sm transition-colors duration-200 shadow-sm">
                                            تعديل
                                        </a>
                                        <a href="students?action=delete&id=${student.id}"
                                           onclick="return confirm('هل أنت متأكد من حذف هذا الطالب؟')"
                                           class="bg-red-500 hover:bg-red-600 text-white font-semibold px-4 py-1.5 rounded-lg text-sm transition-colors duration-200 shadow-sm">
                                            حذف
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>

        <div class="bg-slate-50 border-t border-slate-100 px-6 py-3">
            <span class="text-slate-500 text-sm">إجمالي الطلاب: <strong class="text-blue-700 font-bold">${students.size()}</strong></span>
        </div>
    </div>

</div>
</body>
</html>
