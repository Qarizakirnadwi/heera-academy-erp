package com.heera.teacher;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateAssignmentServlet")
public class UpdateAssignmentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(request.getParameter("assignment_id"));
            int teacherId = Integer.parseInt(request.getParameter("teacher_id"));
            int classId = Integer.parseInt(request.getParameter("class_id"));
            int sectionId = Integer.parseInt(request.getParameter("section_id"));
            int subjectId = Integer.parseInt(request.getParameter("subject_id"));

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/heera_academy",
                    "root",
                    "Zakir@123");

            PreparedStatement ps = con.prepareStatement(
                    "UPDATE teacher_assignments SET teacher_id=?, class_id=?, section_id=?, subject_id=? WHERE assignment_id=?");

            ps.setInt(1, teacherId);
            ps.setInt(2, classId);
            ps.setInt(3, sectionId);
            ps.setInt(4, subjectId);
            ps.setInt(5, id);

            ps.executeUpdate();

            con.close();

            response.sendRedirect("admin/assign_teacher.jsp?success=Updated Successfully");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin/assign_teacher.jsp?error=Update Failed");
        }
    }
}
