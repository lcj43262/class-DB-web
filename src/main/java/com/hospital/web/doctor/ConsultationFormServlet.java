package com.hospital.web.doctor;

import com.hospital.model.entity.Appointment;
import com.hospital.service.AppointmentService;
import com.hospital.web.support.DoctorViewAttributes;
import java.text.SimpleDateFormat;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet({"/backend/updateConsultationView"})
public class ConsultationFormServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String patientId = request.getParameter("patientId");
        Integer sPatientId = new Integer(patientId);

        AppointmentService appointmentService = new AppointmentService();

        String appointmentId = request.getParameter("appointmentId");
        List<Appointment> appointmentList = appointmentService.selectByPatientId(sPatientId);
        request.setAttribute("AppointmentList", appointmentList);
        request.setAttribute("patientId", patientId);
        request.setAttribute("appointmentId_write", appointmentId);
        for (Appointment appointment : appointmentList) {
            if (String.valueOf(appointment.getAppointmentId()).equals(appointmentId)) {
                request.setAttribute("selectedAppointment", appointment);
                break;
            }
        }
        DoctorViewAttributes.people(request);
        request.setAttribute("consultationTimeValue", new SimpleDateFormat("yyyy-MM-dd'T'HH:mm").format(new Date()));
        request.getRequestDispatcher("/writeOrder.jsp").forward(request, response);
        //修改页面展示
    }
}
