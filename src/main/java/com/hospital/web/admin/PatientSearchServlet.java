package com.hospital.web.admin;

import com.hospital.model.entity.Patient;
import com.hospital.service.PatientService;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/admin/getPatients")
public class PatientSearchServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        List<Patient> patients = new PatientService().selectAll();
        request.setAttribute("patientList", patients);
        String role = (String) request.getSession().getAttribute("identity");
        if ("1".equals(role)) {
            request.getRequestDispatcher("/patient/doctorList.jsp").forward(request, response);
        } else if ("3".equals(role)) {
            request.getRequestDispatcher("/admin/patientList.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
