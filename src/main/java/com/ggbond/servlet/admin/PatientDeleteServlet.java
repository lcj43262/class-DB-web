package com.ggbond.servlet.admin;

import com.ggbond.service.PatientManageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/patientDelete")
public class PatientDeleteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String sId = req.getParameter("id");
        Integer id = new Integer(sId);
        PatientManageService patientManageService = new PatientManageService();
        patientManageService.deletePatientCxt(id);
        resp.sendRedirect(req.getContextPath()+"/admin/patientManagement");
    }
}
