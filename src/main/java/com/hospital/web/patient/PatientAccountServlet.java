package com.hospital.web.patient;

import com.hospital.model.entity.Patient;
import com.hospital.service.PatientService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(value = {"/patient/showBackAccount"})
public class PatientAccountServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("showBackAccount Post请求");
        String idCardNumber = (String) request.getSession().getAttribute("username");
        Patient patient = new PatientService().getByIdCardNumber(idCardNumber);
        request.setAttribute("patientBack",patient);
        request.getRequestDispatcher("/patient/account.jsp").forward(request,response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request,response);
    }
}
