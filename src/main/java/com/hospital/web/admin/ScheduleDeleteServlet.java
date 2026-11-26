package com.hospital.web.admin;

import com.hospital.service.ScheduleManagementService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/scheduleDelete")
public class ScheduleDeleteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String s_id = request.getParameter("id");
        Integer id = new Integer(s_id);
        ScheduleManagementService scheduleManagementService = new ScheduleManagementService();
        scheduleManagementService.deleteSchedule(id);
        request.getSession().setAttribute("configurationNotice", "排班已删除。");
        response.sendRedirect(request.getContextPath()+"/admin/scheduleManagement");
    }
}
