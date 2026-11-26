package com.ggbond.servlet.admin;


import com.ggbond.pojo.Doctor;
import com.ggbond.pojo.DoctorSchedule;
import com.ggbond.service.DoctorService;

import com.ggbond.service.ScheduleManagementService;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/admin/scheduleAdd")
@MultipartConfig
public class ScheduleAddServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String jobNumber = req.getParameter("jobNumber");
        String s_date = req.getParameter("date");
        String s_visitCount = req.getParameter("visitCount");
        String s_startTime = req.getParameter("startTime");
        String remark =  req.getParameter("remark");

//        String s_doctorId = req.getParameter("doctorId");
//        Integer doctorId = new Integer(s_doctorId);

        Integer visitCount = new Integer(s_visitCount);

        //此处转换日期
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm");
        Date parsedDate = null;
        try {
            parsedDate = dateFormat.parse(s_date + " " + s_startTime);
        } catch (ParseException e) {
            e.printStackTrace(); // 处理解析异常
        }
        Timestamp date = new Timestamp(parsedDate.getTime());



        //根据jobNumber获取id
        Doctor doctor = new DoctorService().getDoctorByJobNumber(jobNumber);
        Integer doctorId = doctor.getDoctorId();

        DoctorSchedule doctorSchedule = new DoctorSchedule();
        doctorSchedule.setDoctorId(doctorId);
        doctorSchedule.setDate(date);
        doctorSchedule.setRemarks(remark);
        doctorSchedule.setDepartmentId(doctor.getDepartmentId());

        doctorSchedule.setVisitCount(visitCount);

        ScheduleManagementService scheduleManagementService = new ScheduleManagementService();
        scheduleManagementService.addSchedule(doctorSchedule);

        resp.sendRedirect(req.getContextPath()+"/admin/scheduleManagement");

    }
}
