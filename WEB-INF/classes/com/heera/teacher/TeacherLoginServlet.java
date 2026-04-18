package com.heera.teacher;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.sql.*;

public class TeacherLoginServlet extends HttpServlet {

    // When someone opens /teacher/login directly
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // redirect to login page
        response.sendRedirect("teacher_login.html");
    }

    // When login form is submitted
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("Servlet Hit!");
        response.setContentType("text/html");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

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
                    "SELECT teacher_id, full_name FROM teachers WHERE username=? AND password=?");

            ps.setString(1, username);
            ps.setString(2, password);

            rs = ps.executeQuery();

            if (rs.next()) {

                int teacherId = rs.getInt("teacher_id");
                String teacherName = rs.getString("full_name");

                // Create Session
                HttpSession session = request.getSession();
                session.setAttribute("teacher_id", teacherId);
                session.setAttribute("teacher_name", teacherName);

                // Redirect to dashboard
                response.sendRedirect(request.getContextPath() + "/teacher/teacher_dashboard.jsp");

            } else {

                response.getWriter().println("<h3>Invalid Username or Password</h3>");

            }

        } catch (Exception e) {
            response.getWriter().println("Database Error: " + e.getMessage());
        }
    }
}