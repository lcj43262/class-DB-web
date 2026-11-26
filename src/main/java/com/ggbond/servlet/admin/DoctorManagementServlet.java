package com.ggbond.servlet.admin;

import com.ggbond.pojo.Doctor;
import com.ggbond.service.DoctorManageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/doctorManagement")
public class DoctorManagementServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        List<Doctor> doctorList= new DoctorManageService().selectAll();
        req.setAttribute("doctorList", doctorList);
        req.getRequestDispatcher("/admin/doctorManage.jsp").forward(req,resp);
    }
}