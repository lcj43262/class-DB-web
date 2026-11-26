package com.ggbond.servlet.backend;


import com.ggbond.service.DepartmentService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(value = "/deleteDepartment")
public class DeleteDepartmentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html;charset=utf-8");
        req.setCharacterEncoding("UTF-8");
        String departmentId=req.getParameter("departmentId");
        String departmentPid=req.getParameter("departmentPid");
        System.out.println(departmentId+"!!!!!!!"+departmentPid+"!!!!!!!!!!!!!!!!!!!!!!!!!!");
        Integer idepartmentId=Integer.parseInt(departmentId);
        System.out.println(idepartmentId);
        new DepartmentService().delete(idepartmentId);
        req.getRequestDispatcher("/Department?departmentId="+departmentPid).forward(req,resp);

    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req,resp);
    }
}
