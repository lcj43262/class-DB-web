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

@WebServlet(value = "/Department")
public class DepartmentListServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html;charset=utf-8");
        req.setCharacterEncoding("UTF-8");
        System.out.println("------  查询二级科室请求  ---------");


//        String departmentIdx=req.getParameter("departmentIdx");
        String departmentId=req.getParameter("departmentId");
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
            req.setAttribute("sonDepartment",sonDepartmentList);   //查询结果放入request作用域
            req.setAttribute("departmentId",departmentId);
            req.getRequestDispatcher("/admin/departmentList.jsp").forward(req,resp);   //跳转到打印页面展示结果

    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        doPost(req,resp);
    }
}
