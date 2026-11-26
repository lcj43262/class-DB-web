package com.ggbond.servlet.backend;

import com.ggbond.pojo.Doctor;
import com.ggbond.service.DoctorService;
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
public class UpdateDoctorPwdServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("修改医生密码");
        Doctor doctor=new Doctor();
        String jobNumber = req.getParameter("jobNumber");
        String newPassword = req.getParameter("newPassword");

        String password_H5 = DigestUtils.md5Hex(newPassword);
        doctor.setPassword(password_H5);
        doctor.setJobNumber(jobNumber);

        DoctorService doctorService = new DoctorService();
        doctorService.modifyDoctorPwd(doctor);
        System.out.println("Update："+doctor);
        System.out.println("重新回到界面");
        req.getRequestDispatcher("/backend/GetCurrentDoctorPwdServlet").forward(req,resp);
    }
}
