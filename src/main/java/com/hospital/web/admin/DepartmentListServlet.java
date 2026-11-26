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

@WebServlet(value = "/Department")
public class DepartmentListServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");
        request.setCharacterEncoding("UTF-8");
        System.out.println("------  查询二级科室请求  ---------");


//        String departmentIdx=req.getParameter("departmentIdx");
        String departmentId=request.getParameter("departmentId");
//        System.out.println(departmentIdx);
        Integer iId=null;
        if(departmentId!=null){
            iId=Integer.parseInt(departmentId);
        }

        System.out.println(iId+"   @@@@@@@@@@@@@@@@@@@");
            List<Department> sonDepartmentList= new DepartmentService().findSonDepartment(iId);


            System.out.println("\n----*  查询结果： *-----\n");
            System.out.println("\n----*  查询结果： *-----\n");
            for (Department sonDepartment:sonDepartmentList)
            {System.out.println(sonDepartment);}
            request.setAttribute("sonDepartment",sonDepartmentList);   //查询结果放入request作用域
            request.setAttribute("departmentId",departmentId);
            request.setAttribute("parentDepartment", new DepartmentService().getById(iId));
            com.hospital.web.support.AdminConfigurationViews.notice(request);
            request.getRequestDispatcher("/admin/departmentList.jsp").forward(request,response);   //跳转到打印页面展示结果

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        doPost(request,response);
    }
}
