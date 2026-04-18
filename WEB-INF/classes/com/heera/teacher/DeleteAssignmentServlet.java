package com.heera.teacher;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DeleteAssignmentServlet")
public class DeleteAssignmentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        try {

            int assignmentId = Integer.parseInt(id);

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/heera_academy",
                    "root",
                    "Zakir@123");

            PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM teacher_assignments WHERE assignment_id=?");

            ps.setInt(1, assignmentId);

            ps.executeUpdate();

            con.close();

            response.sendRedirect("admin/assign_teacher.jsp?success=Deleted Successfully");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin/assign_teacher.jsp?error=Delete Failed");
        }
    }
}