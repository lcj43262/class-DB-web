package com.ggbond.servlet.admin;

import com.ggbond.service.DoctorManageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/doctorDelete")
public class DoctorDeleteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String sId = req.getParameter("id");
        Integer id = new Integer(sId);
        DoctorManageService doctorManageService = new DoctorManageService();
        doctorManageService.deleteDoctor(id);
        resp.sendRedirect(req.getContextPath()+"/admin/doctorManagement");
    }
}
