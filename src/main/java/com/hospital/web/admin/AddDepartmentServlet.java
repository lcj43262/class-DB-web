package com.hospital.web.admin;

import com.hospital.model.entity.Department;
import com.hospital.service.DepartmentService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;


@WebServlet(value = "/addDepartment")

public class AddDepartmentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");
        request.setCharacterEncoding("UTF-8");
        System.out.println("收到数据");
        String departmentName=request.getParameter("departmentName");
        String departmentPid=request.getParameter("departmentPid");
        String departmentLevel=request.getParameter("departmentLevel");
        String departmentDescription=request.getParameter("departmentDescription");   //拿到传来的数据


        String s =request.getParameter("departmentId");
        System.out.println("能不能传过来"+s);


        Integer idepartmentLevel=Integer.parseInt(departmentLevel);
        System.out.println(idepartmentLevel);



        Integer departmentPidInt = null;
        System.out.println(departmentPid);
        if(departmentPid!=null&&!departmentPid.equals("")){
            departmentPidInt = Integer.parseInt(departmentPid);
        }

        if(departmentLevel.equals("1"))
        {
            Department department=new Department(null,departmentName,departmentPidInt,idepartmentLevel,departmentDescription);
            new DepartmentService().add(department);
            request.setAttribute("departmentId",departmentPid);
            request.getSession().setAttribute("configurationNotice", "一级科室已新增。");
            response.sendRedirect(request.getContextPath() + "/rootDepartment");
        }

        else
        {
            String rootDepartmentId=request.getParameter("rootDepartmentId");
            Integer iRootDepartmentId=Integer.parseInt(rootDepartmentId);



            Department department=new Department(null,departmentName,iRootDepartmentId,idepartmentLevel,departmentDescription);
            new DepartmentService().add(department);
            request.setAttribute("departmentId",iRootDepartmentId);
            request.getSession().setAttribute("configurationNotice", "二级科室已新增。");
            response.sendRedirect(request.getContextPath() + "/Department?departmentId=" + iRootDepartmentId);
        }



    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("rootDepartments", new DepartmentService().getRootDepartment());
        request.getRequestDispatcher("/WEB-INF/views/admin/department-form.jsp").forward(request, response);
    }
}
