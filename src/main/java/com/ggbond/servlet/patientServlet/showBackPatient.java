package com.ggbond.servlet.patientServlet;

import com.ggbond.pojo.Patient;
import com.ggbond.service.PatientService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(value = {"/patient/showBackPatient"})
public class showBackPatient extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("患者信息回显");
        String idCardNumber = (String) req.getSession().getAttribute("username");
//        String idCardNumber = req.getParameter("username");
        Patient patient = new PatientService().getByIdCardNumber(idCardNumber);
        System.out.println("患者信息："+patient);
        req.setAttribute("patientBack",patient);
        req.getRequestDispatcher("/patient/modifyPatient.jsp").forward(req,resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req,resp);
    }
}
