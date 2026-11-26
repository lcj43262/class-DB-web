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
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/admin/doctorAdd")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,    // 2MB
        maxFileSize = 1024 * 1024 * 10,       // 10MB
        maxRequestSize = 1024 * 1024 * 50)    // 50MB
public class DoctorAddServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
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

        System.out.println(departmentId);
        System.out.println(departmentId);
        System.out.println(departmentId);
        System.out.println(departmentId);
        System.out.println(departmentId);
        System.out.println(departmentId);

        String entryDateValue = request.getParameter("entryDate");

        // 使用 SimpleDateFormat 解析字符串日期
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date utilDate;

        try {
            utilDate = sdf.parse(entryDateValue); // 解析字符串为 java.util.Date
        } catch (ParseException e) {
            e.printStackTrace();
            // 处理日期解析异常，比如日志记录或返回错误信息给用户
            return;
        }

        // 将 java.util.Date 转换为 java.sql.Date
        java.sql.Date sqlDate = new java.sql.Date(utilDate.getTime());

        // 现在 sqlDate 是 java.sql.Date 类型的对象，可以在数据库操作中使用它
        System.out.println("sqlDate: " + sqlDate);

        java.sql.Date entryDate = sqlDate;



        Part filePart = request.getPart("avatarFile");

        String appPath = request.getServletContext().getRealPath("images");
        String savePath = appPath;

        File uploadDir = new File(savePath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        String newFileName = "avatar" + jobNumber + ".jpg";

        String filePath = savePath + File.separator + newFileName;
        if (filePart != null && filePart.getSize() > 0) {
            filePart.write(filePath);
        } else {
            newFileName = "avatar1.jpg";
        }

        Doctor doctor = new Doctor();
        doctor.setJobNumber(jobNumber);
        doctor.setPassword(com.hospital.support.PasswordUtils.fromAdminForm(password, null));
        doctor.setName(name);
        doctor.setPhone(phone);
        doctor.setEmail(email);
        doctor.setIntroduction(introduction);
        doctor.setRegistrationFee(registrationFee);
        doctor.setEntryDate(entryDate);
        doctor.setDepartmentId(departmentId);
        doctor.setProfessionalTitleId(professionalTitleId);
        doctor.setAvatar("/images/" + newFileName);

        System.out.println(doctor);
        System.out.println(doctor);
        System.out.println(doctor);
        System.out.println(doctor);
        System.out.println(doctor);
        System.out.println(doctor);

        DoctorManagementService doctorService = new DoctorManagementService();
        doctorService.addDoctor(doctor);
        request.getSession().setAttribute("peopleNotice", "医生已新增。");

        response.sendRedirect(request.getContextPath()+"/admin/doctorManagement");
    }
}
