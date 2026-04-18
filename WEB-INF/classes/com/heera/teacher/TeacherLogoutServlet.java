package com.heera.teacher;

import jakarta.servlet.http.*;
import java.io.IOException;

public class TeacherLogoutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);

        if (session != null) {
            session.invalidate();
        }

        response.sendRedirect("teacher_login.html");
    }
}
