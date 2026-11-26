package com.hospital.web.admin;

import com.hospital.service.DoctorManagementService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/doctorDelete")
public class DoctorDeleteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idValue = request.getParameter("id");
        Integer id = new Integer(idValue);
        DoctorManagementService doctorManageService = new DoctorManagementService();
        doctorManageService.deleteDoctor(id);
        request.getSession().setAttribute("peopleNotice", "医生已删除。");
        response.sendRedirect(request.getContextPath()+"/admin/doctorManagement");
    }
}
