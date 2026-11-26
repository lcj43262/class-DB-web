package com.hospital.web.admin;

import com.hospital.model.entity.Doctor;
import com.hospital.service.DoctorManagementService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/doctorEditView")
public class DoctorEditViewServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        request.setAttribute("id", id);
        Integer _id = new Integer(id);
        Doctor doctor = new DoctorManagementService().selectById(_id);
        request.setAttribute("doctor", doctor);
        com.hospital.web.support.AdminPeopleViews.doctorOptions(request);
        request.getRequestDispatcher("/admin/doctorEdit.jsp").forward(request,response);
    }
}
