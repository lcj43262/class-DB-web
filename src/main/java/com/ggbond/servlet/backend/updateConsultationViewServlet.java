package com.ggbond.servlet.backend;

import com.ggbond.pojo.Appointments;
import com.ggbond.service.AppointmentService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet({"/backend/updateConsultationView"})
public class updateConsultationViewServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String patientId = req.getParameter("patientId");
        Integer sPatientId = new Integer(patientId);

        AppointmentService appointmentService = new AppointmentService();

        String appointmentId = req.getParameter("appointmentId");
        List<Appointments> appointmentList = appointmentService.selectByPatientId(sPatientId);
        req.setAttribute("AppointmentList", appointmentList);
        req.setAttribute("patientId", patientId);
        req.setAttribute("appointmentId_write", appointmentId);
        req.getRequestDispatcher("/writeOrder.jsp").forward(req, resp);
        //修改页面展示
    }
}
