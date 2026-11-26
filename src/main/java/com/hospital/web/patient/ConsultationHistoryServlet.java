package com.hospital.web.patient;

import com.hospital.model.view.ConsultationSummary;
import com.hospital.model.entity.Patient;
import com.hospital.service.ConsultationService;
import com.hospital.service.PatientService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.List;

@WebServlet(value = {"/patient/getConsultationList"})
public class ConsultationHistoryServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String idCardNumber = session == null ? null : (String) session.getAttribute("username");
        if (session == null || !"1".equals(session.getAttribute("identity"))
                || idCardNumber == null || idCardNumber.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?requiredRole=patient");
            return;
        }
        Patient patient = new PatientService().getByIdCardNumber(idCardNumber);
        if (patient == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?requiredRole=patient");
            return;
        }
        Integer patientId = patient.getPatientId();
        String doctorName = request.getParameter("doctorName");
        String dateStr = request.getParameter("date");

        Date date = null;
        if(dateStr!=null&&!dateStr.equals("")){
            try {
                date = new Date(new SimpleDateFormat("yyyy-MM-dd").parse(dateStr).getTime());
            } catch (ParseException e) {
                e.printStackTrace();
            }
        }

        System.out.println("查询问诊记录参数：["+patientId+"-"+doctorName+"-"+date+"]");
        List<ConsultationSummary> list = new ConsultationService().getConsultationList(patientId,doctorName,date);

        //保存数据转发
        request.setAttribute("consultationList",list);
        request.getRequestDispatcher("/patient/consultationList.jsp").forward(request,response);


    }
}
