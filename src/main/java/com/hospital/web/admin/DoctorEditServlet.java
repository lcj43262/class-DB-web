package com.hospital.web.admin;

import com.hospital.model.entity.Doctor;
import com.hospital.service.DoctorManagementService;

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
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String idValue = request.getParameter("id");
        String jobNumber = request.getParameter("jobNumber");
        String password = request.getParameter("password");
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String introduction = request.getParameter("introduction");
        String registrationFeeValue = request.getParameter("registrationFee");
        String departmentIdValue = request.getParameter("departmentId");
        String professionalTitleIdValue = request.getParameter("professionalTitleId");

        BigDecimal registrationFee = new BigDecimal(registrationFeeValue);
        Integer departmentId = new Integer(departmentIdValue);
        Integer professionalTitleId = new Integer(professionalTitleIdValue);

        Integer id = new Integer(idValue);
        Doctor existingDoctor = new DoctorManagementService().selectById(id);


        Part filePart = request.getPart("avatarFile");

        String appPath = request.getServletContext().getRealPath("images");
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
        doctor.setPassword(com.hospital.support.PasswordUtils.fromAdminForm(password, existingDoctor.getPassword()));
        doctor.setName(name);
        doctor.setPhone(phone);
        doctor.setEmail(email);
        doctor.setIntroduction(introduction);
        doctor.setRegistrationFee(registrationFee);
        doctor.setDepartmentId(departmentId);
        doctor.setProfessionalTitleId(professionalTitleId);
        doctor.setAvatar(avatarPath);

        DoctorManagementService doctorService = new DoctorManagementService();
        doctorService.editDoctor(doctor);
        request.getSession().setAttribute("peopleNotice", "医生资料已保存。");

        response.sendRedirect(request.getContextPath()+"/admin/doctorManagement");



    }
}
