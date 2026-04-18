package com.heera.teacher;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class EnterMarksServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int enrollmentId = Integer.parseInt(request.getParameter("enrollment_id"));
        int subjectId = Integer.parseInt(request.getParameter("subject_id"));
        int examId = Integer.parseInt(request.getParameter("exam_id"));
        int marksObtained = Integer.parseInt(request.getParameter("marks_obtained"));
        int totalMarks = Integer.parseInt(request.getParameter("total_marks"));

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/heera_academy", "root", "Zakir@123");

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO marks(enrollment_id, subject_id, exam_id, marks_obtained, total_marks) VALUES (?, ?, ?, ?, ?)");

            ps.setInt(1, enrollmentId);
            ps.setInt(2, subjectId);
            ps.setInt(3, examId);
            ps.setInt(4, marksObtained);
            ps.setInt(5, totalMarks);

            ps.executeUpdate();

            out.println("<h3>Marks Saved Successfully ✅</h3>");
            out.println("<a href='teacher/enter_marks.jsp'>Enter More</a>");

        } catch (Exception e) {

            out.println("<h3>Error Occurred</h3>");
            out.println(e.getMessage());

        }
    }
}