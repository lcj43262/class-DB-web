package com.ggbond.servlet.admin;

import com.ggbond.pojo.Doctor;
import com.ggbond.service.DoctorManageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/doctorEditView")
public class DoctorEditViewServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");
        req.setAttribute("id", id);
        Integer _id = new Integer(id);
        Doctor doctor = new DoctorManageService().selectById(_id);
        req.setAttribute("doctor", doctor);
        req.getRequestDispatcher("/admin/doctorEdit.jsp").forward(req,resp);
    }
}
