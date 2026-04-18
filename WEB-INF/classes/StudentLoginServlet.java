import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/StudentLoginServlet")
public class StudentLoginServlet extends HttpServlet {

    // ✅ HANDLE GET
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(request.getContextPath() + "/student/studentLogin.jsp");
    }

    // ✅ HANDLE POST
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String admissionNumber = request.getParameter("admission_number");
        String dob = request.getParameter("dob"); // hidden field (YYYY-MM-DD)

        // ✅ VALIDATION
        if (admissionNumber == null || admissionNumber.trim().isEmpty() ||
                dob == null || dob.trim().isEmpty()) {

            response.sendRedirect(request.getContextPath() +
                    "/student/studentLogin.jsp?error=Please enter all fields");
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/heera_academy",
                    "root",
                    "Zakir@123");

            ps = con.prepareStatement(
                    "SELECT s.*, c.class_name, sec.section_name " +
                            "FROM students s " +
                            "JOIN enrollments e ON s.student_id = e.student_id " +
                            "JOIN classes c ON e.class_id = c.class_id " +
                            "LEFT JOIN sections sec ON e.section_id = sec.section_id " +
                            "WHERE s.admission_number=? AND s.dob=? AND e.status='active'");

            ps.setString(1, admissionNumber.trim());
            ps.setString(2, dob.trim());

            rs = ps.executeQuery();

            if (rs.next()) {

                int studentId = rs.getInt("student_id");

                HttpSession session = request.getSession();

                session.setAttribute("student", admissionNumber);
                session.setAttribute("student_id", studentId);
                session.setAttribute("studentName", rs.getString("full_name"));
                session.setAttribute("studentPhoto", rs.getString("photo_name"));
                session.setAttribute("admissionNumber", rs.getString("admission_number"));
                session.setAttribute("studentClass", rs.getString("class_name"));
                String sectionName = rs.getString("section_name");
                session.setAttribute("studentSection", sectionName);
                // ✅ SUCCESS
                response.sendRedirect(request.getContextPath() + "/student/studentDashboard.jsp");

            } else {

                // ❌ LOGIN FAIL
                response.sendRedirect(request.getContextPath() +
                        "/student/studentLogin.jsp?error=Invalid Admission Number or DOB");
            }

        } catch (Exception e) {
            e.printStackTrace();

            response.sendRedirect(request.getContextPath() +
                    "/student/studentLogin.jsp?error=Something went wrong");

        } finally {
            // ✅ CLOSE RESOURCES (VERY IMPORTANT)
            try {
                if (rs != null)
                    rs.close();
            } catch (Exception e) {
            }
            try {
                if (ps != null)
                    ps.close();
            } catch (Exception e) {
            }
            try {
                if (con != null)
                    con.close();
            } catch (Exception e) {
            }
        }
    }
}