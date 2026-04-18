package com.heera.teacher;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/GetSectionsServlet")
public class GetSectionsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // ✅ Default option
        out.println("<option value=''>Select Section</option>");

        try {

            String classIdStr = request.getParameter("class_id");

            // 🔥 DEBUG (IMPORTANT)
            System.out.println("Received class_id = " + classIdStr);

            if (classIdStr == null || classIdStr.trim().equals("")) {
                return;
            }

            int classId = Integer.parseInt(classIdStr.trim()); // 🔥 trim added

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/heera_academy",
                    "root",
                    "Zakir@123");

            PreparedStatement ps = con.prepareStatement(
                    "SELECT section_id, section_name FROM sections WHERE class_id=?");

            ps.setInt(1, classId);

            ResultSet rs = ps.executeQuery();

            boolean found = false;

            while (rs.next()) {
                found = true;

                out.println("<option value='" + rs.getInt("section_id") + "'>"
                        + rs.getString("section_name") + "</option>");
            }

            if (!found) {
                out.println("<option>No Sections Found</option>");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<option>Error Loading</option>");
        }
    }
}