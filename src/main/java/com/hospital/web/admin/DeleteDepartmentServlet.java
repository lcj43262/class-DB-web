package com.hospital.web.admin;


import com.hospital.service.DepartmentService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(value = "/deleteDepartment")
public class DeleteDepartmentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");
        request.setCharacterEncoding("UTF-8");
        String departmentId=request.getParameter("departmentId");
        String departmentPid=request.getParameter("departmentPid");
        System.out.println(departmentId+"!!!!!!!"+departmentPid+"!!!!!!!!!!!!!!!!!!!!!!!!!!");
        Integer idepartmentId=Integer.parseInt(departmentId);
        System.out.println(idepartmentId);
        new DepartmentService().delete(idepartmentId);
        request.getSession().setAttribute("configurationNotice", "二级科室已删除。");
        request.getRequestDispatcher("/Department?departmentId="+departmentPid).forward(request,response);

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request,response);
    }
}
