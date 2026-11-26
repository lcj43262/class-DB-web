package com.ggbond.servlet.patientServlet;

import com.ggbond.pojo.Appointments;
import com.ggbond.pojo.DoctorSchedule;
import com.ggbond.service.AppointmentService;
import com.ggbond.service.DoctorScheduleService;
import com.ggbond.service.PatientService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;

@WebServlet(value = {"/patient/makeAppointment"})
public class MakeAppointment extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("患者预约post");
        //获取参数
        String idCardNumber = (String) req.getSession().getAttribute("username");
        String scheduleId = req.getParameter("scheduleId");
        System.out.println("预约信息："+idCardNumber+"-"+scheduleId);

        //插入预约数据
        DoctorSchedule schedule = new DoctorScheduleService().getById(Integer.parseInt(scheduleId));
        System.out.println(schedule);
        Integer patientId = new PatientService().getByIdCardNumber(idCardNumber).getPatientId();
        Integer doctorId = schedule.getDoctorId();
        Timestamp date = schedule.getDate();
        Appointments appointment = new Appointments(null,patientId,doctorId,date,"booked");
        new AppointmentService().add(appointment);
        System.out.println("预约成功！！！");


        //*****************
//        req.setAttribute("bookedScheduleId",scheduleId);
//        req.getRequestDispatcher("/patient/")

    }
}
