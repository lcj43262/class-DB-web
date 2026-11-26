package com.hospital.web.admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/scheduleEditView")
public class ScheduleEditViewServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        request.setAttribute("id", id);
        request.setAttribute("schedule", new com.hospital.service.DoctorScheduleService().getById(Integer.parseInt(id)));
        com.hospital.web.support.AdminConfigurationViews.schedules(request);
        request.getRequestDispatcher("/admin/scheduleEdit.jsp").forward(request,response);



    }
}
