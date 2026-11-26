package com.hospital.web.admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/scheduleAddView")
public class ScheduleAddViewServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        com.hospital.web.support.AdminConfigurationViews.schedules(request);
        request.getRequestDispatcher("/admin/scheduleAdd.jsp").forward(request,response);

    }
}
