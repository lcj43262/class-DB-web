package com.hospital.web.admin;

import com.hospital.service.PatientManagementService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/patientDelete")
public class PatientDeleteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idValue = request.getParameter("id");
        Integer id = new Integer(idValue);
        PatientManagementService patientManageService = new PatientManagementService();
        patientManageService.deletePatientCxt(id);
        request.getSession().setAttribute("peopleNotice", "患者已删除。");
        response.sendRedirect(request.getContextPath()+"/admin/patientManagement");
    }
}
