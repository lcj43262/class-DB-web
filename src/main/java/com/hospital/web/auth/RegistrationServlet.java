package com.hospital.web.auth;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;

import com.hospital.persistence.mapper.DoctorMapper;
import com.hospital.persistence.mapper.PatientMapper;
import com.hospital.model.entity.Doctor;
import com.hospital.model.entity.Patient;
import com.hospital.service.DepartmentService;
import com.hospital.service.DoctorService;
import com.hospital.service.PatientService;
import com.hospital.service.ProfessionalTitleService;
import com.hospital.persistence.SqlSessions;
import org.apache.commons.codec.digest.DigestUtils;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.ibatis.session.SqlSession;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.UUID;
@MultipartConfig
@WebServlet(value = {"/register"})
public class RegistrationServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("registrationDepartments", new DepartmentService().selectAll());
        request.setAttribute("registrationTitles", new ProfessionalTitleService().selectAll());
        request.getRequestDispatcher("/WEB-INF/views/auth/registration.jsp").forward(request, response);
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=utf-8");
        Patient patient = null;
        Doctor doctor = null;
        //获取普通参数
        String jobNumber = request.getParameter("jobNumber");
        String password = request.getParameter("password");
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");


        //获取文件参数（头像）
        Part part = request.getPart("photo");
        part.getSize();//做一个是否上传图片的处理
        String fileName = part.getSubmittedFileName();//获取上传的真实文件名称
        String suffix=fileName.substring(fileName.lastIndexOf("."));//lastIndexOf 从最后一次出现.的位置做截取,得到.jpg
        String newFileName = UUID.randomUUID().toString()+suffix;
        //将文件进行写入到服务器指定位置
        com.hospital.support.UploadUtils.save(getServletContext(), part, newFileName);

        //进行注册
        String identity = request.getParameter("identity");
        if(identity.equals("我是患者")){
            //注册患者
            patient = new Patient();
            patient.setPatientId(null);
            patient.setIdCardNumber(jobNumber);
            patient.setPassword(password);
            //密码加密
            patient.setPassword(DigestUtils.md5Hex(patient.getPassword()));

            patient.setName(name);
            patient.setAvatar("/images/uploads/" +newFileName);
            patient.setPhone(phone);
            patient.setEmail(email);
            patient.setBalance(new BigDecimal("0"));
            //插入新注册患者信息
            new PatientService().addPatient(patient);

        }
        else{
            //注册医生
            doctor = new Doctor();
            doctor.setDoctorId(null);
            doctor.setJobNumber(jobNumber);
            doctor.setPassword(password);
            //加密密码
            doctor.setPassword(DigestUtils.md5Hex(doctor.getPassword()));

            doctor.setName(name);
            doctor.setAvatar("/images/uploads/" +newFileName);
            doctor.setPhone(phone);
            doctor.setEmail(email);
            doctor.setIntroduction(request.getParameter("introduction"));
            doctor.setRegistrationFee(new BigDecimal(request.getParameter("fee")));
            try {
                Date utilDate = new SimpleDateFormat("yyyy-MM-dd").parse((String)request.getParameter("date"));
                doctor.setEntryDate(new java.sql.Date(utilDate.getTime()));
            } catch (ParseException e) {
                e.printStackTrace();
            }
            doctor.setDepartmentId(new DepartmentService().getByName(request.getParameter("department")).getDepartmentId());
            doctor.setProfessionalTitleId(new ProfessionalTitleService().getByName(request.getParameter("title")).getId());
            //插入新注册医生信息
            new DoctorService().addDoctor(doctor);


        }
        response.sendRedirect(request.getContextPath() + "/login.jsp?registered=true");

        //重定向回到login页面
        /*resp.sendRedirect(req.getContextPath()+"/login.jsp");*/


    }
}
