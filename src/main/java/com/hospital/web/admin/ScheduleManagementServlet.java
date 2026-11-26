package com.hospital.web.admin;

import com.hospital.model.entity.DoctorSchedule;
import com.hospital.service.ScheduleManagementService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/scheduleManagement")
public class ScheduleManagementServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<DoctorSchedule> doctorScheduleList = new ScheduleManagementService().selectAll();
        request.setAttribute("scheduleList", doctorScheduleList);
        com.hospital.web.support.AdminConfigurationViews.schedules(request);
        com.hospital.web.support.AdminConfigurationViews.notice(request);
        request.getRequestDispatcher("/admin/scheduleManage.jsp").forward(request,response);

    }
}
