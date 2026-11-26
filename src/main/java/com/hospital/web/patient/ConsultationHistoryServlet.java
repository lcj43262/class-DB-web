package com.hospital.web.patient;

import com.hospital.model.view.ConsultationSummary;
import com.hospital.service.ConsultationService;
import com.hospital.service.PatientService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.List;

@WebServlet(value = {"/patient/getConsultationList"})
public class ConsultationHistoryServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("患者查看就诊记录get");
        String idCardNumber = (String) request.getSession().getAttribute("username");

        Integer patientId = new PatientService().getByIdCardNumber(idCardNumber).getPatientId();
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
