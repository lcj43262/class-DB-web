package com.hospital.web.doctor;

import com.hospital.model.entity.Consultation;
import com.hospital.service.ConsultationService;
import com.hospital.web.support.DoctorViewAttributes;
import com.github.pagehelper.PageInfo;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet({"/consultationList"})
public class ConsultationListServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        //设置一下默认页的数据
        String pageNumberValue=request.getParameter("pageNum");
        //初始页面默认为1
        Integer pageNum=1;
        //初始条数默认为4
        Integer pageSize=4;
        //如果不为空
        if(pageNumberValue!=null && !"".equals(pageNumberValue)){
            pageNum=Integer.parseInt(pageNumberValue);
        }
        ConsultationService consultationService=new ConsultationService();
        PageInfo<Consultation> pageInfo=consultationService.list(pageNum,pageSize);
        //拆开放置  单独的  也可存一个作用域  第一行不要
        request.setAttribute("consultationList",pageInfo.getList());
        request.setAttribute("pageInfo",pageInfo);
        DoctorViewAttributes.people(request);
        request.getRequestDispatcher("/consultationList.jsp").forward(request,response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}
