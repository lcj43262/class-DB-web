package com.hospital.web.admin;

import com.hospital.model.entity.Patient;
import com.hospital.service.PatientManagementService;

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

@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,    // 2MB
        maxFileSize = 1024 * 1024 * 10,       // 10MB
        maxRequestSize = 1024 * 1024 * 50)    // 50MB
@WebServlet("/admin/patientEdit")
public class PatientEditServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String idValue = request.getParameter("id");
        String idCardNumber = request.getParameter("idCardNumber");
        String password = request.getParameter("password");
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String balanceValue = request.getParameter("balance");


        Integer id = new Integer(idValue);
        Patient existingPatient = new PatientManagementService().selectById(id);
        BigDecimal balance = new BigDecimal(balanceValue);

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

        String newFileName = "avatar" + idCardNumber + ".jpg";

        String filePath = savePath + File.separator + newFileName;
        String avatarPath = existingPatient.getAvatar();
        if (filePart != null && filePart.getSize() > 0) {
            filePart.write(filePath);
            avatarPath = "/images/" + newFileName;
        }



        Patient patient = new Patient();
        patient.setPatientId(id);
        patient.setIdCardNumber(idCardNumber);
        patient.setPassword(com.hospital.support.PasswordUtils.fromAdminForm(password, existingPatient.getPassword()));
        patient.setName(name);
        patient.setPhone(phone);
        patient.setEmail(email);
        patient.setBalance(balance);
        patient.setAvatar(avatarPath);

        PatientManagementService patientService = new PatientManagementService();
        patientService.editPatient(patient);
        request.getSession().setAttribute("peopleNotice", "患者资料已保存。");

        response.sendRedirect(request.getContextPath()+"/admin/patientManagement");

    }
}
