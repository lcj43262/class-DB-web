package com.ggbond.servlet.patientServlet;

import com.ggbond.pojo.Patient;
import com.ggbond.service.PatientService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(value = {"/patient/showBackAccount"})
public class showBackAccount extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("showBackAccount Post请求");
        String idCardNumber = (String) req.getSession().getAttribute("username");
        Patient patient = new PatientService().getByIdCardNumber(idCardNumber);
        req.setAttribute("patientBack",patient);
        req.getRequestDispatcher("/patient/account.jsp").forward(req,resp);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req,resp);
    }
}
