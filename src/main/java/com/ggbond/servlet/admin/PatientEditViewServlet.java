package com.ggbond.servlet.admin;

import com.ggbond.pojo.Patient;
import com.ggbond.service.PatientManageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/patientEditView")
public class PatientEditViewServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");
        req.setAttribute("id", id);
        Integer _id = new Integer(id);
        Patient patient = new PatientManageService().selectById(_id);
        req.setAttribute("patient", patient);
        req.getRequestDispatcher("/admin/patientEdit.jsp").forward(req,resp);

    }
}
