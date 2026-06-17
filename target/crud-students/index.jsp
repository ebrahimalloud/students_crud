<%--
    index.jsp - Application Entry Point
    When the user visits the root URL (e.g., http://localhost:8080/crud-students/),
    this page immediately redirects them to the student list.
    There is nothing to display here — it's just a redirect.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<% response.sendRedirect(request.getContextPath() + "/students?action=list"); %>
