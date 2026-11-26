package com.hospital.web.doctor;

import com.hospital.model.entity.Doctor;
import com.hospital.service.DoctorService;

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
public class UpdateDoctorProfileServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        System.out.println("修改患者信息");

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=utf-8");
        Doctor doctor=new Doctor();

        Part part = request.getPart("image");
        if(part != null && part.getSize()>0){
            String fileName=part.getSubmittedFileName();
            String suffix = fileName.substring(fileName.lastIndexOf("."));
            String newFileName = UUID.randomUUID().toString().replaceAll("-","")+suffix;
            com.hospital.support.UploadUtils.save(getServletContext(), part, newFileName);
            doctor.setAvatar("/images/uploads/" + newFileName);
        }
        else{
            String avatar = request.getParameter("avatar");
            doctor.setAvatar(avatar);
            System.out.println(avatar);

        }
        String jobNumber = request.getParameter("jobNumber");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String introduction = request.getParameter("introduction");

        doctor.setJobNumber(jobNumber);
        doctor.setEmail(email);
        doctor.setPhone(phone);
        doctor.setIntroduction(introduction);

        DoctorService doctorService = new DoctorService();
        doctorService.modifyDoctor(doctor);
        request.setAttribute("doctorProfileSaved", true);

        request.getRequestDispatcher("/backend/currentDoctorInfoServlet").forward(request,response);
    }
}
