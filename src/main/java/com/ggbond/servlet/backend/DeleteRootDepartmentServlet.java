package com.ggbond.servlet.backend;

import com.ggbond.pojo.Department;
import com.ggbond.service.DepartmentService;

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
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html;charset=utf-8");
        req.setCharacterEncoding("UTF-8");
        String rootDepartmentId=req.getParameter("rootDepartmentId");
        Integer irootDepartmentId=Integer.parseInt(rootDepartmentId);
        List<Department> departmentList=new DepartmentService().findSonDepartment(irootDepartmentId);
        System.out.println(irootDepartmentId+"@@@@@@@@@@@@@@");
        System.out.println( departmentList);
        if (departmentList.isEmpty())
        {
            //删除
            new DepartmentService().delete(irootDepartmentId);
            req.setAttribute("hadDeleted","yes");

            req.getRequestDispatcher("/rootDepartment").forward(req,resp);

        }
        else
        {
            //不删除
            req.setAttribute("hadDeleted","no");
            req.getRequestDispatcher("/rootDepartment").forward(req,resp);
        }

    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req,resp);
    }
}
