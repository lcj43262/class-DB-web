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


@WebServlet(value = "/rootDepartment")
public class RootDepartmentListServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");
        request.setCharacterEncoding("UTF-8");
        System.out.println("------  查询一级科室请求  ---------");


        List<Department> rootDepartmentList= new DepartmentService().getRootDepartment();
        System.out.println("\n----*  查询结果： *-----\n");
        System.out.println("\n----*  查询结果： *-----\n");
        for (Department rootDepartment:rootDepartmentList)
        {System.out.println(rootDepartment);}


        request.setAttribute("hadDeleted",request.getAttribute("hadDeleted"));
        request.setAttribute("rootDepartmentList",rootDepartmentList);   //查询结果放入request作用域
        com.hospital.web.support.AdminConfigurationViews.notice(request);
        request.getRequestDispatcher("/admin/rootDepartmentList.jsp").forward(request,response);   //跳转到打印页面展示结果

    }
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request,response);
    }
}
