package com.smart.controller;

import com.smart.dao.SessionDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.RequestDispatcher;

@WebServlet("/ScheduleServlet")
public class ScheduleServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        SessionDAO dao = new SessionDAO();

        request.setAttribute("sessionList", dao.getAllSessions());

        RequestDispatcher rd = request.getRequestDispatcher("schedule.jsp");
        rd.forward(request, response);
    }
}