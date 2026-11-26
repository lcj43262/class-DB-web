package com.hospital.web.admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/doctorAddView")
public class DoctorAddViewServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        com.hospital.web.support.AdminPeopleViews.doctorOptions(request);
        request.getRequestDispatcher("/admin/doctorAdd.jsp").forward(request,response);
    }
}
