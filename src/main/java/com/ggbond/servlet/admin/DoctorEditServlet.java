package com.ggbond.servlet.admin;

import com.ggbond.pojo.Doctor;
import com.ggbond.service.DoctorManageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/admin/doctorEdit")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,    // 2MB
        maxFileSize = 1024 * 1024 * 10,       // 10MB
        maxRequestSize = 1024 * 1024 * 50)    // 50MB
public class DoctorEditServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String sId = req.getParameter("id");
        String jobNumber = req.getParameter("jobNumber");
        String password = req.getParameter("password");
        String name = req.getParameter("name");
        String phone = req.getParameter("phone");
        String email = req.getParameter("email");
        String introduction = req.getParameter("introduction");
        String s_registrationFee = req.getParameter("registrationFee");
        String s_departmentId = req.getParameter("departmentId");
        String s_professionalTitleId = req.getParameter("professionalTitleId");

        BigDecimal registrationFee = new BigDecimal(s_registrationFee);
        Integer departmentId = new Integer(s_departmentId);
        Integer professionalTitleId = new Integer(s_professionalTitleId);

        Integer id = new Integer(sId);
        Doctor existingDoctor = new DoctorManageService().selectById(id);


        Part filePart = req.getPart("avatarFile");

        String appPath = req.getServletContext().getRealPath("images");
        String savePath = appPath;

        System.out.println();
        System.out.println(savePath);
        System.out.println();

        File uploadDir = new File(savePath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        String newFileName = "avatar" + jobNumber + ".jpg";

        String filePath = savePath + File.separator + newFileName;
        String avatarPath = existingDoctor.getAvatar();
        if (filePart != null && filePart.getSize() > 0) {
            filePart.write(filePath);
            avatarPath = "/images/" + newFileName;
        }

        Doctor doctor = new Doctor();
        doctor.setDoctorId(id);
        doctor.setJobNumber(jobNumber);
        doctor.setPassword(com.ggbond.utils.PasswordUtils.fromAdminForm(password, existingDoctor.getPassword()));
        doctor.setName(name);
        doctor.setPhone(phone);
        doctor.setEmail(email);
        doctor.setIntroduction(introduction);
        doctor.setRegistrationFee(registrationFee);
        doctor.setDepartmentId(departmentId);
        doctor.setProfessionalTitleId(professionalTitleId);
        doctor.setAvatar(avatarPath);

        DoctorManageService doctorService = new DoctorManageService();
        doctorService.editDoctor(doctor);

        resp.sendRedirect(req.getContextPath()+"/admin/doctorManagement");



    }
}
