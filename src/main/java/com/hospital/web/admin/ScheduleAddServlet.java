package com.hospital.web.admin;


import com.hospital.model.entity.Doctor;
import com.hospital.model.entity.DoctorSchedule;
import com.hospital.service.DoctorService;

import com.hospital.service.ScheduleManagementService;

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
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String jobNumber = request.getParameter("jobNumber");
        String dateValue = request.getParameter("date");
        String visitCountValue = request.getParameter("visitCount");
        String startTimeValue = request.getParameter("startTime");
        String remark =  request.getParameter("remark");

//        String s_doctorId = req.getParameter("doctorId");
//        Integer doctorId = new Integer(s_doctorId);

        Integer visitCount = new Integer(visitCountValue);

        //此处转换日期
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm");
        Date parsedDate = null;
        try {
            parsedDate = dateFormat.parse(dateValue + " " + startTimeValue);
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
        request.getSession().setAttribute("configurationNotice", "排班已新增。");

        response.sendRedirect(request.getContextPath()+"/admin/scheduleManagement");

    }
}
