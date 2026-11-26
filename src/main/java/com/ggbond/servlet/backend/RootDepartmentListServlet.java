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


@WebServlet(value = "/rootDepartment")
public class RootDepartmentListServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html;charset=utf-8");
        req.setCharacterEncoding("UTF-8");
        System.out.println("------  查询一级科室请求  ---------");


        List<Department> rootDepartmentList= new DepartmentService().getRootDepartment();
        System.out.println("\n----*  查询结果： *-----\n");
        System.out.println("\n----*  查询结果： *-----\n");
        for (Department rootDepartment:rootDepartmentList)
        {System.out.println(rootDepartment);}


        req.setAttribute("hadDeleted",req.getAttribute("hadDeleted"));
        req.setAttribute("rootDepartmentList",rootDepartmentList);   //查询结果放入request作用域
        req.getRequestDispatcher("/admin/rootDepartmentList.jsp").forward(req,resp);   //跳转到打印页面展示结果

    }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req,resp);
    }
}
