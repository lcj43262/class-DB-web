package com.ggbond.servlet.admin;

import com.ggbond.pojo.Patient;
import com.ggbond.service.PatientManageService;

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
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String idCardNumber = req.getParameter("idCardNumber");
        String password = req.getParameter("password");
        String name = req.getParameter("name");
        String phone = req.getParameter("phone");
        String email = req.getParameter("email");
        String s_balance = req.getParameter("balance");

        BigDecimal balance = new BigDecimal(s_balance);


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

        String newFileName = "avatar" + idCardNumber + ".jpg";

        String filePath = savePath + File.separator + newFileName;
        if (filePart != null && filePart.getSize() > 0) {
            filePart.write(filePath);
        } else {
            newFileName = "avatar2.jpg";
        }

        Patient patient = new Patient();
        patient.setIdCardNumber(idCardNumber);
        patient.setPassword(com.ggbond.utils.PasswordUtils.fromAdminForm(password, null));
        patient.setName(name);
        patient.setPhone(phone);
        patient.setEmail(email);
        patient.setBalance(balance);
        patient.setAvatar("/images/" + newFileName);

        PatientManageService patientService = new PatientManageService();
        patientService.addPatient(patient);

        resp.sendRedirect(req.getContextPath()+"/admin/patientManagement");




    }
}
