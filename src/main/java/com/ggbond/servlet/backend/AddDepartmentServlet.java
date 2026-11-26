package com.ggbond.servlet.backend;

import com.ggbond.pojo.Department;
import com.ggbond.service.DepartmentService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;


@WebServlet(value = "/addDepartment")

public class AddDepartmentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html;charset=utf-8");
        req.setCharacterEncoding("UTF-8");
        System.out.println("收到数据");
        String departmentName=req.getParameter("departmentName");
        String departmentPid=req.getParameter("departmentPid");
        String departmentLevel=req.getParameter("departmentLevel");
        String departmentDescription=req.getParameter("departmentDescription");   //拿到传来的数据


        String s =req.getParameter("departmentId");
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
            req.setAttribute("departmentId",departmentPid);
            req.getRequestDispatcher("/rootDepartment").forward(req, resp);
        }

        else
        {
            String rootDepartmentId=req.getParameter("rootDepartmentId");
            Integer iRootDepartmentId=Integer.parseInt(rootDepartmentId);



            Department department=new Department(null,departmentName,iRootDepartmentId,idepartmentLevel,departmentDescription);
            new DepartmentService().add(department);
            req.setAttribute("departmentId",iRootDepartmentId);
            req.getRequestDispatcher("/rootDepartment").forward(req, resp);
        }



    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
      doPost(req,resp);
    }
}
