package com.heera.teacher;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

public class SaveMarksServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String subjectIdStr = request.getParameter("subject_id");
        String examIdStr = request.getParameter("exam_id");
        String totalMarksStr = request.getParameter("total_marks");

        try {

            int subjectId = Integer.parseInt(subjectIdStr);
            int examId = Integer.parseInt(examIdStr);
            int totalMarks = Integer.parseInt(totalMarksStr);

            String[] enrollmentIds = request.getParameterValues("enrollment_id");

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/heera_academy",
                    "root",
                    "Zakir@123");

            for (String eid : enrollmentIds) {

                int enrollmentId = Integer.parseInt(eid);

                // 🔥 IMPORTANT LINE
                String marksStr = request.getParameter("marks_" + eid);

                int marks = Integer.parseInt(marksStr);

                PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO marks (enrollment_id, subject_id, exam_id, marks_obtained, total_marks) VALUES (?,?,?,?,?)");

                ps.setInt(1, enrollmentId);
                ps.setInt(2, subjectId);
                ps.setInt(3, examId);
                ps.setInt(4, marks);
                ps.setInt(5, totalMarks);

                ps.executeUpdate();
            }

            con.close();

            response.sendRedirect(request.getContextPath() + "/teacher/marks_success.jsp");

        } catch (Exception e) {
            e.printStackTrace();

            response.getWriter().println("ERROR: " + e);
        }
    }
}