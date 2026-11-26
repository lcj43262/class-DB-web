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
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/admin/doctorAdd")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,    // 2MB
        maxFileSize = 1024 * 1024 * 10,       // 10MB
        maxRequestSize = 1024 * 1024 * 50)    // 50MB
public class DoctorAddServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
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

        System.out.println(departmentId);
        System.out.println(departmentId);
        System.out.println(departmentId);
        System.out.println(departmentId);
        System.out.println(departmentId);
        System.out.println(departmentId);

        String s_entryDate = req.getParameter("entryDate");

        // 使用 SimpleDateFormat 解析字符串日期
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date utilDate;

        try {
            utilDate = sdf.parse(s_entryDate); // 解析字符串为 java.util.Date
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



        Part filePart = req.getPart("avatarFile");

        String appPath = req.getServletContext().getRealPath("images");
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
        doctor.setPassword(com.ggbond.utils.PasswordUtils.fromAdminForm(password, null));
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

        DoctorManageService doctorService = new DoctorManageService();
        doctorService.addDoctor(doctor);

        resp.sendRedirect(req.getContextPath()+"/admin/doctorManagement");
    }
}
