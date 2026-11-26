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

@WebServlet("/admin/patientAdd")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,    // 2MB
        maxFileSize = 1024 * 1024 * 10,       // 10MB
        maxRequestSize = 1024 * 1024 * 50)    // 50MB
public class PatientAddServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String idCardNumber = request.getParameter("idCardNumber");
        String password = request.getParameter("password");
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String balanceValue = request.getParameter("balance");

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
        if (filePart != null && filePart.getSize() > 0) {
            filePart.write(filePath);
        } else {
            newFileName = "avatar2.jpg";
        }

        Patient patient = new Patient();
        patient.setIdCardNumber(idCardNumber);
        patient.setPassword(com.hospital.support.PasswordUtils.fromAdminForm(password, null));
        patient.setName(name);
        patient.setPhone(phone);
        patient.setEmail(email);
        patient.setBalance(balance);
        patient.setAvatar("/images/" + newFileName);

        PatientManagementService patientService = new PatientManagementService();
        patientService.addPatient(patient);
        request.getSession().setAttribute("peopleNotice", "患者已新增。");

        response.sendRedirect(request.getContextPath()+"/admin/patientManagement");




    }
}
