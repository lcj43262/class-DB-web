package com.ggbond.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;

import com.ggbond.mapper.DoctorMapper;
import com.ggbond.mapper.PatientMapper;
import com.ggbond.pojo.Doctor;
import com.ggbond.pojo.Patient;
import com.ggbond.service.DepartmentService;
import com.ggbond.service.DoctorService;
import com.ggbond.service.PatientService;
import com.ggbond.service.ProfessionService;
import com.ggbond.utils.DBUtils;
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
public class Register extends HttpServlet {

    /*public boolean existsPatient(String userName){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        PatientMapper patientMapper = sqlSession.getMapper(PatientMapper.class);
        return patientMapper.selectPatientCountByIdCard(userName)==0 ?true: false;
    }

    public boolean existsDoctor(String userName){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        DoctorMapper Mapper = sqlSession.getMapper(DoctorMapper.class);
        return Mapper.selectDoctorCountByJobNumber(userName)==0 ?true: false;
    }*/
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=utf-8");
        Patient patient = null;
        Doctor doctor = null;
        //获取普通参数
        String jobNumber = req.getParameter("jobNumber");
        String password = req.getParameter("password");
        String name = req.getParameter("name");
        String phone = req.getParameter("phone");
        String email = req.getParameter("email");


        //获取文件参数（头像）
        Part part = req.getPart("photo");
        part.getSize();//做一个是否上传图片的处理
        String fileName = part.getSubmittedFileName();//获取上传的真实文件名称
        String suffix=fileName.substring(fileName.lastIndexOf("."));//lastIndexOf 从最后一次出现.的位置做截取,得到.jpg
        String newFileName = UUID.randomUUID().toString()+suffix;
        //将文件进行写入到服务器指定位置
        com.ggbond.utils.UploadUtils.save(getServletContext(), part, newFileName);

        //进行注册
        String identity = req.getParameter("identity");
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
            doctor.setIntroduction(req.getParameter("introduction"));
            doctor.setRegistrationFee(new BigDecimal(req.getParameter("fee")));
            try {
                Date utilDate = new SimpleDateFormat("yyyy-MM-dd").parse((String)req.getParameter("date"));
                doctor.setEntryDate(new java.sql.Date(utilDate.getTime()));
            } catch (ParseException e) {
                e.printStackTrace();
            }
            doctor.setDepartmentId(new DepartmentService().getByName(req.getParameter("department")).getDepartmentId());
            doctor.setProfessionalTitleId(new ProfessionService().getByName(req.getParameter("title")).getId());
            //插入新注册医生信息
            new DoctorService().addDoctor(doctor);


        }
        resp.sendRedirect(req.getContextPath() + "/index.jsp"); // 重定向到网站的根路径或其他适当的页面

        //重定向回到login页面
        /*resp.sendRedirect(req.getContextPath()+"/login.jsp");*/


    }
}
