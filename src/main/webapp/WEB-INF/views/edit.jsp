<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>تعديل بيانات الطالب</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Cairo:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { font-family: 'Cairo', sans-serif; }
        input:focus { outline: none; }
    </style>
</head>
<body class="min-h-screen bg-gradient-to-br from-slate-100 to-amber-50 flex items-center justify-center p-4">

<div class="w-full max-w-lg">

    <div class="bg-white rounded-2xl shadow-lg overflow-hidden">

        <div class="bg-gradient-to-l from-amber-400 to-amber-600 p-6">
            <div class="flex items-center gap-4">
                <div class="bg-white/20 rounded-xl p-3 text-2xl">&#x270F;&#xFE0F;</div>
                <div>
                    <h1 class="text-xl font-bold text-white">تعديل بيانات الطالب</h1>
                    <p class="text-amber-100 text-sm mt-0.5">قم بتعديل البيانات ثم احفظ</p>
                </div>
            </div>
        </div>

        <div class="p-6">
            <form action="students" method="post">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" value="${student.id}">

                <div class="mb-4">
                    <label class="block text-slate-700 font-semibold mb-1.5 text-sm">الاسم</label>
                    <input type="text" name="firstName"
                           class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-slate-700 focus:border-amber-400 focus:ring-2 focus:ring-amber-100 transition-all duration-200"
                           value="${student.firstName}" required maxlength="100">
                </div>

                <div class="mb-4">
                    <label class="block text-slate-700 font-semibold mb-1.5 text-sm">اللقب</label>
                    <input type="text" name="lastName"
                           class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-slate-700 focus:border-amber-400 focus:ring-2 focus:ring-amber-100 transition-all duration-200"
                           value="${student.lastName}" required maxlength="100">
                </div>

                <div class="mb-4">
                    <label class="block text-slate-700 font-semibold mb-1.5 text-sm">البريد الإلكتروني</label>
                    <input type="email" name="email"
                           class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-slate-700 focus:border-amber-400 focus:ring-2 focus:ring-amber-100 transition-all duration-200"
                           value="${student.email}" required maxlength="150">
                </div>

                <div class="mb-6">
                    <label class="block text-slate-700 font-semibold mb-1.5 text-sm">العمر</label>
                    <input type="number" name="age"
                           class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-slate-700 focus:border-amber-400 focus:ring-2 focus:ring-amber-100 transition-all duration-200"
                           value="${student.age}" required min="10" max="100">
                </div>

                <div class="flex gap-3">
                    <button type="submit"
                            class="flex-1 bg-amber-500 hover:bg-amber-600 text-white font-bold py-2.5 rounded-xl transition-colors duration-200 shadow-sm">
                        تحديث
                    </button>
                    <a href="students?action=list"
                       class="flex-1 bg-slate-100 hover:bg-slate-200 text-slate-600 font-bold py-2.5 rounded-xl text-center transition-colors duration-200">
                        إلغاء
                    </a>
                </div>

            </form>
        </div>
    </div>

    <p class="text-center mt-4">
        <a href="students?action=list" class="text-slate-400 hover:text-slate-600 text-sm transition-colors duration-200">
            &#8594; العودة إلى القائمة
        </a>
    </p>

</div>

</body>
</html>
