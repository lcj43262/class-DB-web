package com.hospital.web.admin;

import com.hospital.model.entity.Patient;
import com.hospital.service.PatientManagementService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;
import com.hospital.web.support.AdminPeopleViews;

@WebServlet("/admin/patientManagement")
public class PatientManagementServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<Patient> patientList= new PatientManagementService().selectAll();

//        //解密显示
//        for(int i = 0;i<patientList.size();i++){
//            Patient patient = patientList.get(i);
//            patient.setPassword(patient.getPassword());
//            patientList.set(i,patient);
//        }
        String query = request.getParameter("q");
        request.setAttribute("peopleTotal", patientList.size());
        request.setAttribute("patientList", patientList.stream().filter(patient -> AdminPeopleViews.matches(query,
                patient.getName(), patient.getIdCardNumber(), patient.getPhone())).collect(Collectors.toList()));
        AdminPeopleViews.notice(request);
        request.getRequestDispatcher("/admin/patientManage.jsp").forward(request,response);
    }
}
