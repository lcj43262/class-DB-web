package com.hospital.web.doctor;
import com.hospital.model.entity.Doctor;
import com.hospital.service.DoctorService;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/backend/currentDoctorInfoServlet")
public class DoctorProfileServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        /*HttpSession session = req.getSession();*/
        DoctorService doctorService = new DoctorService();
        /*String jubNumber = (String) session.getAttribute("username");*/
        String jubNumber = (String) request.getSession().getAttribute("username");
        Doctor doctor = doctorService.getDoctorByJobNumber(jubNumber);
        System.out.println("医生信息："+doctor);
        request.setAttribute("doctorBack",doctor);

        request.getRequestDispatcher("/doctor/doctorDetails.jsp").forward(request,response);
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request,response);
    }
}
