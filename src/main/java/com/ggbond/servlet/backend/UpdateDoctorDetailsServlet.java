package com.ggbond.servlet.backend;

import com.ggbond.pojo.Doctor;
import com.ggbond.service.DoctorService;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;
import java.util.UUID;

@WebServlet("/backend/updateDoctorDetailsServlet")
@MultipartConfig
public class UpdateDoctorDetailsServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        System.out.println("修改患者信息");

        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=utf-8");
        Doctor doctor=new Doctor();

        Part part = req.getPart("image");
        if(part.getSize()>0){
            String fileName=part.getSubmittedFileName();
            String suffix = fileName.substring(fileName.lastIndexOf("."));
            String newFileName = UUID.randomUUID().toString().replaceAll("-","")+suffix;
            com.ggbond.utils.UploadUtils.save(getServletContext(), part, newFileName);
            doctor.setAvatar("images/uploads/" + newFileName);
        }
        else{
            String avatar = req.getParameter("avatar");
            doctor.setAvatar(avatar);
            System.out.println(avatar);

        }
        String jobNumber = req.getParameter("jobNumber");
        String phone = req.getParameter("phone");
        String email = req.getParameter("email");
        String introduction = req.getParameter("introduction");

        doctor.setJobNumber(jobNumber);
        doctor.setEmail(email);
        doctor.setPhone(phone);
        doctor.setIntroduction(introduction);

        DoctorService doctorService = new DoctorService();
        doctorService.modifyDoctor(doctor);

        req.getRequestDispatcher("/backend/currentDoctorInfoServlet").forward(req,resp);
    }
}
