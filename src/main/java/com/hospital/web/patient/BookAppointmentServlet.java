package com.hospital.web.patient;

import com.hospital.model.entity.Appointment;
import com.hospital.model.entity.DoctorSchedule;
import com.hospital.service.AppointmentService;
import com.hospital.service.DoctorScheduleService;
import com.hospital.service.PatientService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;

@WebServlet(value = {"/patient/makeAppointment"})
public class BookAppointmentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("患者预约post");
        //获取参数
        String idCardNumber = (String) request.getSession().getAttribute("username");
        String scheduleId = request.getParameter("scheduleId");
        System.out.println("预约信息："+idCardNumber+"-"+scheduleId);

        //插入预约数据
        DoctorSchedule schedule = new DoctorScheduleService().getById(Integer.parseInt(scheduleId));
        System.out.println(schedule);
        Integer patientId = new PatientService().getByIdCardNumber(idCardNumber).getPatientId();
        Integer doctorId = schedule.getDoctorId();
        Timestamp date = schedule.getDate();
        Appointment appointment = new Appointment(null,patientId,doctorId,date,"booked");
        new AppointmentService().add(appointment);
        System.out.println("预约成功！！！");


        //*****************
//        req.setAttribute("bookedScheduleId",scheduleId);
//        req.getRequestDispatcher("/patient/")

    }
}
