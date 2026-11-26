package com.hospital.web.doctor;

import com.hospital.model.entity.Appointment;
import com.hospital.service.AppointmentService;
import com.hospital.web.support.DoctorViewAttributes;
import com.github.pagehelper.PageInfo;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet({"/appointmentList"})
public class AppointmentListServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        //设置一下默认页的数据
        String pageNumberValue=request.getParameter("pageNum");
        //初始页面默认为1
        Integer pageNum=1;
        //初始条数默认为6
        Integer pageSize=6;
        //如果不为空
        if(pageNumberValue!=null && !"".equals(pageNumberValue)){
            pageNum=Integer.parseInt(pageNumberValue);
        }
        AppointmentService appointmentService=new AppointmentService();
        PageInfo<Appointment> pageInfo=appointmentService.list(pageNum,pageSize);
        //拆开放置  单独的  也可存一个作用域  第一行不要
        request.setAttribute("appointmentList",pageInfo.getList());
        request.setAttribute("pageInfo",pageInfo);
        DoctorViewAttributes.people(request);
        request.getRequestDispatcher("/appointmentList.jsp").forward(request,response);
    }
}
