package com.ggbond.servlet.backend;

import com.ggbond.pojo.Appointments;
import com.ggbond.pojo.Consultation;
import com.ggbond.service.AppointmentService;
import com.ggbond.service.ConsultationService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;

@WebServlet({"/backend/updateConsultation"})
public class updateConsultationServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //回显到分页展示

        req.setCharacterEncoding("utf-8");

        String sPatientId=req.getParameter("patientId");
        String sDoctorId=req.getParameter("doctorId");
        String sConsultationTime=req.getParameter("consultationTime");
        String sIsHospitalRegistered=req.getParameter("isHospitalRegistered");
        String sIsHospitalized=req.getParameter("isHospitalized");
        String sMedicalAdviceCase=req.getParameter("medicalAdviceCase");

        System.out.println(sPatientId);
        System.out.println(sDoctorId);
        System.out.println(sConsultationTime);
        System.out.println(sIsHospitalRegistered);
        System.out.println(sIsHospitalized);
        System.out.println(sMedicalAdviceCase);
        System.out.println((sMedicalAdviceCase.getClass()));

        //前台获取的参数
        Integer patientId = null;
        if (sPatientId != null && !"".equals(sPatientId)) {
            patientId = Integer.parseInt(sPatientId);
        }

        Integer doctorId = null;
        if (sDoctorId != null && !"".equals(sDoctorId)) {
            doctorId = Integer.parseInt(sDoctorId);
        }

        Timestamp consultationTime = null;
        if (sConsultationTime != null && !"".equals(sConsultationTime)) {
            consultationTime = Timestamp.valueOf(sConsultationTime);
        }

        Integer isHospitalRegistered = null;
        if (sIsHospitalRegistered != null && !"".equals(sIsHospitalRegistered)) {
            isHospitalRegistered = Integer.parseInt(sIsHospitalRegistered);
        }

        Integer isHospitalized = null;
        if (sIsHospitalized != null && !"".equals(sIsHospitalized)) {
            isHospitalized = Integer.parseInt(sIsHospitalized);
        }



        // 创建 Consultation 对象并设置属性
        Consultation consultation = new Consultation();
        consultation.setPatientId(patientId);
        consultation.setDoctorId(doctorId);
        consultation.setConsultationTime(consultationTime);
        consultation.setIsHospitalRegistered(isHospitalRegistered);
        consultation.setIsHospitalized(isHospitalized);
        consultation.setMedicalAdviceCase(sMedicalAdviceCase);

        // 调用服务层方法添加 Consultation
        ConsultationService consultationService = new ConsultationService();
        consultationService.add(consultation);

        String appointmentId = req.getParameter("appointmentId");
        System.out.println("\n\n\n\n\n参数appointmentid："+appointmentId);
        // 更新 appointment 表的 status 从 booked 变为 completed
        if (patientId != null && doctorId != null) {
            Appointments appointments = new Appointments();
            appointments.setAppointmentId(Integer.parseInt(appointmentId));
            appointments.setPatientId(patientId);
            appointments.setDoctorId(doctorId);
            appointments.setStatus("completed");
            AppointmentService appointmentService = new AppointmentService();
            appointmentService.updateInfo(appointments);
        }

        // 添加完成后重定向回到之前的页面
        resp.sendRedirect(req.getContextPath() + "/consultationList");
    }
}

