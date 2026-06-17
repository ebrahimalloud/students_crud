package students;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAOImpl implements StudentDAO {

    @Override
    public List<Student> getAllStudents() {
        List<Student> list = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT * FROM students ORDER BY id DESC");
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                list.add(toStudent(rs));
            }

        } catch (SQLException e) { e.printStackTrace(); }

        return list;
    }

    @Override
    public Student getStudentById(int id) {

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT * FROM students WHERE id = ?")) {

            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) return toStudent(rs);

        } catch (SQLException e) { e.printStackTrace(); }

        return null;
    }

    @Override
    public void addStudent(Student s) {

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(
                     "INSERT INTO students (first_name, last_name, email, age) VALUES (?, ?, ?, ?)")) {

            stmt.setString(1, s.getFirstName());
            stmt.setString(2, s.getLastName());
            stmt.setString(3, s.getEmail());
            stmt.setInt   (4, s.getAge());
            stmt.executeUpdate();

        } catch (SQLException e) { e.printStackTrace(); }
    }

    @Override
    public void updateStudent(Student s) {

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(
                     "UPDATE students SET first_name=?, last_name=?, email=?, age=? WHERE id=?")) {

            stmt.setString(1, s.getFirstName());
            stmt.setString(2, s.getLastName());
            stmt.setString(3, s.getEmail());
            stmt.setInt   (4, s.getAge());
            stmt.setInt   (5, s.getId());
            stmt.executeUpdate();

        } catch (SQLException e) { e.printStackTrace(); }
    }

    @Override
    public void deleteStudent(int id) {

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement("DELETE FROM students WHERE id = ?")) {

            stmt.setInt(1, id);
            stmt.executeUpdate();

        } catch (SQLException e) { e.printStackTrace(); }
    }

    private Student toStudent(ResultSet rs) throws SQLException {
        return new Student(
            rs.getInt("id"),
            rs.getString("first_name"),
            rs.getString("last_name"),
            rs.getString("email"),
            rs.getInt("age")
        );
    }
}
