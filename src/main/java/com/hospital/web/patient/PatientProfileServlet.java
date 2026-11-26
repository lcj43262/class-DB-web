package com.hospital.web.patient;

import com.hospital.model.entity.Patient;
import com.hospital.service.PatientService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(value = {"/patient/showBackPatient"})
public class PatientProfileServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("患者信息回显");
        String idCardNumber = (String) request.getSession().getAttribute("username");
//        String idCardNumber = req.getParameter("username");
        Patient patient = new PatientService().getByIdCardNumber(idCardNumber);
        System.out.println("患者信息："+patient);
        request.setAttribute("patientBack",patient);
        request.getRequestDispatcher("/patient/modifyPatient.jsp").forward(request,response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request,response);
    }
}
