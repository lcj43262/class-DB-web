package com.ggbond.servlet.patientServlet;

import com.ggbond.pojo.multiPojo.MultiConsultation;
import com.ggbond.service.ConsultationService;
import com.ggbond.service.PatientService;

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
public class getConsultationList extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("患者查看就诊记录get");
        String idCardNumber = (String) req.getSession().getAttribute("username");

        Integer patientId = new PatientService().getByIdCardNumber(idCardNumber).getPatientId();
        String doctorName = req.getParameter("doctorName");
        String dateStr = req.getParameter("date");

        Date date = null;
        if(dateStr!=null&&!dateStr.equals("")){
            try {
                date = new Date(new SimpleDateFormat("yyyy-MM-dd").parse(dateStr).getTime());
            } catch (ParseException e) {
                e.printStackTrace();
            }
        }

        System.out.println("查询问诊记录参数：["+patientId+"-"+doctorName+"-"+date+"]");
        List<MultiConsultation> list = new ConsultationService().getConsultationList(patientId,doctorName,date);

        //保存数据转发
        req.setAttribute("consultationList",list);
        req.getRequestDispatcher("/patient/consultationList.jsp").forward(req,resp);


    }
}
