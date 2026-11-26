package com.ggbond.servlet.admin;

import com.ggbond.service.ScheduleManagementService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/scheduleDelete")
public class ScheduleDeleteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String s_id = req.getParameter("id");
        Integer id = new Integer(s_id);
        ScheduleManagementService scheduleManagementService = new ScheduleManagementService();
        scheduleManagementService.deleteSchedule(id);
        resp.sendRedirect(req.getContextPath()+"/admin/scheduleManagement");
    }
}
