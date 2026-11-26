package com.ggbond.servlet.admin;

import com.ggbond.pojo.DoctorSchedule;
import com.ggbond.service.ScheduleManagementService;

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
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        List<DoctorSchedule> doctorScheduleList = new ScheduleManagementService().selectAll();
        req.setAttribute("scheduleList", doctorScheduleList);
        req.getRequestDispatcher("/admin/scheduleManage.jsp").forward(req,resp);

    }
}
