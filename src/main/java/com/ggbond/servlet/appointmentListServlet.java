package com.ggbond.servlet;

import com.ggbond.pojo.Appointments;
import com.ggbond.service.AppointmentService;
import com.github.pagehelper.PageInfo;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet({"/appointmentList"})
public class appointmentListServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //设置一下默认页的数据
        String strPageNum=req.getParameter("pageNum");
        //初始页面默认为1
        Integer pageNum=1;
        //初始条数默认为6
        Integer pageSize=6;
        //如果不为空
        if(strPageNum!=null && !"".equals(strPageNum)){
            pageNum=Integer.parseInt(strPageNum);
        }
        AppointmentService appointmentService=new AppointmentService();
        PageInfo<Appointments> pageInfo=appointmentService.list(pageNum,pageSize);
        //拆开放置  单独的  也可存一个作用域  第一行不要
        req.setAttribute("appointmentList",pageInfo.getList());
        req.setAttribute("pageInfo",pageInfo);
        req.getRequestDispatcher("/appointmentList.jsp").forward(req,resp);
    }
}

