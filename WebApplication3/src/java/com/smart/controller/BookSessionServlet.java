package com.smart.controller;

import com.smart.bean.SessionBean;
import com.smart.dao.SessionDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class BookSessionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form data
        String studentName = request.getParameter("student_name");
        String branchLocation = request.getParameter("branch_location");
        String lessonType = request.getParameter("lesson_type");

        // Create bean object
        SessionBean session = new SessionBean();
        session.setStudent_name(studentName);
        session.setBranch_location(branchLocation);
        session.setLesson_type(lessonType);
        session.setStatus("Booked");

        // DAO call
        SessionDAO dao = new SessionDAO();
        boolean success = dao.bookSession(session);

        // Redirect or error
        if (success) {
            response.sendRedirect("ScheduleServlet");
        } else {
            response.setContentType("text/html");
            response.getWriter().println("<h3>Failed to book session.</h3>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        response.getWriter().println("<h3>POST method only.</h3>");
    }

    @Override
    public String getServletInfo() {
        return "Book Session Servlet";
    }
}