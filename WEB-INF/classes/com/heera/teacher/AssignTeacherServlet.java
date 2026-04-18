package com.heera.teacher;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AssignTeacherServlet")
public class AssignTeacherServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection con = null;
        PreparedStatement psCheck = null;
        PreparedStatement psInsert = null;
        ResultSet rs = null;

        try {

            // ✅ FETCH PARAMETERS
            String t = request.getParameter("teacher_id");
            String c = request.getParameter("class_id");
            String s = request.getParameter("section_id");
            String sub = request.getParameter("subject_id");

            // ✅ VALIDATION
            if (t == null || t.equals("") ||
                    c == null || c.equals("") ||
                    s == null || s.equals("") ||
                    sub == null || sub.equals("")) {

                response.sendRedirect("admin/assign_teacher.jsp?error=Please select all fields");
                return;
            }

            int teacherId = Integer.parseInt(t);
            int classId = Integer.parseInt(c);
            int sectionId = Integer.parseInt(s);
            int subjectId = Integer.parseInt(sub);

            // ✅ DB CONNECTION
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/heera_academy",
                    "root",
                    "Zakir@123");

            // 🔥 STEP 1: CHECK DUPLICATE
            psCheck = con.prepareStatement(
                    "SELECT * FROM teacher_assignments WHERE teacher_id=? AND class_id=? AND section_id=? AND subject_id=?");

            psCheck.setInt(1, teacherId);
            psCheck.setInt(2, classId);
            psCheck.setInt(3, sectionId);
            psCheck.setInt(4, subjectId);

            rs = psCheck.executeQuery();

            if (rs.next()) {
                // ❌ Duplicate found
                response.sendRedirect("admin/assign_teacher.jsp?error=Already Assigned!");
                return;
            }

            // 🔥 STEP 2: INSERT
            psInsert = con.prepareStatement(
                    "INSERT INTO teacher_assignments (teacher_id, class_id, section_id, subject_id) VALUES (?,?,?,?)");

            psInsert.setInt(1, teacherId);
            psInsert.setInt(2, classId);
            psInsert.setInt(3, sectionId);
            psInsert.setInt(4, subjectId);

            psInsert.executeUpdate();

            // ✅ SUCCESS
            response.sendRedirect("admin/assign_teacher.jsp?success=Assigned Successfully");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin/assign_teacher.jsp?error=Something went wrong");

        } finally {
            // ✅ CLEANUP (VERY IMPORTANT)
            try {
                if (rs != null)
                    rs.close();
                if (psCheck != null)
                    psCheck.close();
                if (psInsert != null)
                    psInsert.close();
                if (con != null)
                    con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}