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
        request.setCharacterEncoding("UTF-8");
        Doctor doctor=new Doctor();
        String jobNumber = (String) request.getSession().getAttribute("username");
        String newPassword = request.getParameter("newPassword");
        String oldPassword = request.getParameter("oldPassword");
        String confirmation = request.getParameter("newPassword2");
        if (jobNumber == null || newPassword == null || newPassword.isEmpty()
                || !newPassword.equals(confirmation) || oldPassword == null || oldPassword.isEmpty()
                || !new com.hospital.service.AuthenticationService().login(jobNumber, DigestUtils.md5Hex(oldPassword), "2")) {
            request.setAttribute("doctorAccountError", "保存失败，请核对当前密码及两次新密码。");
            request.getRequestDispatcher("/backend/GetCurrentDoctorPwdServlet").forward(request, response);
            return;
        }

        String passwordHash = DigestUtils.md5Hex(newPassword);
        doctor.setPassword(passwordHash);
        doctor.setJobNumber(jobNumber);

        DoctorService doctorService = new DoctorService();
        doctorService.modifyDoctorPwd(doctor);
        request.setAttribute("doctorPasswordSaved", true);
        request.getRequestDispatcher("/backend/GetCurrentDoctorPwdServlet").forward(request,response);
    }
}
