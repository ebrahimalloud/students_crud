package students;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {

    private StudentDAO dao;

    @Override
    public void init() {
        dao = new StudentDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "list":   showList(req, res);    break;
            case "add":    showAddForm(req, res);  break;
            case "edit":   showEditForm(req, res); break;
            case "delete": deleteStudent(req, res); break;
            default:       showList(req, res);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        switch (action) {
            case "save":   saveStudent(req, res);   break;
            case "update": updateStudent(req, res); break;
            default:       showList(req, res);
        }
    }

    private void showList(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        List<Student> students = dao.getAllStudents();
        req.setAttribute("students", students);
        req.getRequestDispatcher("/WEB-INF/views/list.jsp").forward(req, res);
    }

    private void showAddForm(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/add.jsp").forward(req, res);
    }

    private void showEditForm(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Student student = dao.getStudentById(id);
        req.setAttribute("student", student);
        req.getRequestDispatcher("/WEB-INF/views/edit.jsp").forward(req, res);
    }

    private void saveStudent(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        Student s = new Student(
            0,
            req.getParameter("firstName"),
            req.getParameter("lastName"),
            req.getParameter("email"),
            Integer.parseInt(req.getParameter("age"))
        );
        dao.addStudent(s);
        res.sendRedirect(req.getContextPath() + "/students?action=list");
    }

    private void updateStudent(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        Student s = new Student(
            Integer.parseInt(req.getParameter("id")),
            req.getParameter("firstName"),
            req.getParameter("lastName"),
            req.getParameter("email"),
            Integer.parseInt(req.getParameter("age"))
        );
        dao.updateStudent(s);
        res.sendRedirect(req.getContextPath() + "/students?action=list");
    }

    private void deleteStudent(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        dao.deleteStudent(Integer.parseInt(req.getParameter("id")));
        res.sendRedirect(req.getContextPath() + "/students?action=list");
    }
}
