package com.ggbond.servlet.admin;

import com.ggbond.pojo.Patient;
import com.ggbond.service.PatientManageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/patientManagement")
public class PatientManagementServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        List<Patient> patientList= new PatientManageService().selectAll();

//        //解密显示
//        for(int i = 0;i<patientList.size();i++){
//            Patient patient = patientList.get(i);
//            patient.setPassword(patient.getPassword());
//            patientList.set(i,patient);
//        }
        req.setAttribute("patientList", patientList);
        req.getRequestDispatcher("/admin/patientManage.jsp").forward(req,resp);
    }
}
