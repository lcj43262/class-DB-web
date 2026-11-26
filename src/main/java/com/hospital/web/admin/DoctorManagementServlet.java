package com.hospital.web.admin;

import com.hospital.model.entity.Doctor;
import com.hospital.service.DoctorManagementService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;
import com.hospital.web.support.AdminPeopleViews;

@WebServlet("/admin/doctorManagement")
public class DoctorManagementServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<Doctor> doctorList= new DoctorManagementService().selectAll();
        String query = request.getParameter("q");
        String department = request.getParameter("departmentId");
        request.setAttribute("peopleTotal", doctorList.size());
        request.setAttribute("doctorList", doctorList.stream()
                .filter(doctor -> AdminPeopleViews.matches(query, doctor.getName(), doctor.getJobNumber(), doctor.getPhone()))
                .filter(doctor -> department == null || department.isEmpty() || department.equals("0")
                        || department.equals(String.valueOf(doctor.getDepartmentId())))
                .collect(Collectors.toList()));
        AdminPeopleViews.doctorOptions(request);
        AdminPeopleViews.notice(request);
        request.getRequestDispatcher("/admin/doctorManage.jsp").forward(request,response);
    }
}
