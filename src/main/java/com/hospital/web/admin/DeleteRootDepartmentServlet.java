package com.hospital.web.admin;

import com.hospital.model.entity.Department;
import com.hospital.service.DepartmentService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(value = "/deleteRootDepartment")
public class DeleteRootDepartmentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");
        request.setCharacterEncoding("UTF-8");
        String rootDepartmentId=request.getParameter("rootDepartmentId");
        Integer irootDepartmentId=Integer.parseInt(rootDepartmentId);
        List<Department> departmentList=new DepartmentService().findSonDepartment(irootDepartmentId);
        System.out.println(irootDepartmentId+"@@@@@@@@@@@@@@");
        System.out.println( departmentList);
        if (departmentList.isEmpty())
        {
            //删除
            new DepartmentService().delete(irootDepartmentId);
            request.setAttribute("hadDeleted","yes");

            request.getRequestDispatcher("/rootDepartment").forward(request,response);

        }
        else
        {
            //不删除
            request.setAttribute("hadDeleted","no");
            request.getRequestDispatcher("/rootDepartment").forward(request,response);
        }

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request,response);
    }
}
