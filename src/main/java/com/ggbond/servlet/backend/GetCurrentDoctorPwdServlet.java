package com.ggbond.servlet.backend;
import com.ggbond.pojo.Doctor;
import com.ggbond.service.DoctorService;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/backend/GetCurrentDoctorPwdServlet")
public class GetCurrentDoctorPwdServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        System.out.println("医生密码回显");


        DoctorService doctorService = new DoctorService();
        String jubNumber = (String) req.getSession().getAttribute("username");
        Doctor doctor = doctorService.getDoctorByJobNumber(jubNumber);

        System.out.println("医生信息："+doctor);

        req.setAttribute("doctorBack",doctor);

        req.getRequestDispatcher("/doctor/doctorPassword.jsp").forward(req,resp);

    }


    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req,resp);
    }
}
