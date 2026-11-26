package com.hospital.web.admin;

import com.hospital.model.entity.Patient;
import com.hospital.service.PatientManagementService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/patientEditView")
public class PatientEditViewServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        request.setAttribute("id", id);
        Integer _id = new Integer(id);
        Patient patient = new PatientManagementService().selectById(_id);
        request.setAttribute("patient", patient);
        request.getRequestDispatcher("/admin/patientEdit.jsp").forward(request,response);

    }
}
