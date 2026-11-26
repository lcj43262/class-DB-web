package com.hospital.web.doctor;

import com.hospital.model.entity.Doctor;
import com.hospital.service.DoctorService;
import org.apache.commons.codec.digest.DigestUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;


@WebServlet("/backend/UpdateDoctorPwdServlet")
@MultipartConfig
public class UpdateDoctorPasswordServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("修改医生密码");
        Doctor doctor=new Doctor();
        String jobNumber = request.getParameter("jobNumber");
        String newPassword = request.getParameter("newPassword");

        String passwordHash = DigestUtils.md5Hex(newPassword);
        doctor.setPassword(passwordHash);
        doctor.setJobNumber(jobNumber);

        DoctorService doctorService = new DoctorService();
        doctorService.modifyDoctorPwd(doctor);
        System.out.println("Update："+doctor);
        System.out.println("重新回到界面");
        request.getRequestDispatcher("/backend/GetCurrentDoctorPwdServlet").forward(request,response);
    }
}
