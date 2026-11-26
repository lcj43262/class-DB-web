package com.ggbond.servlet;

import com.ggbond.pojo.Consultation;
import com.ggbond.service.ConsultationService;
import com.github.pagehelper.PageInfo;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet({"/consultationList"})
public class consultationListServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //设置一下默认页的数据
        String strPageNum=req.getParameter("pageNum");
        //初始页面默认为1
        Integer pageNum=1;
        //初始条数默认为4
        Integer pageSize=4;
        //如果不为空
        if(strPageNum!=null && !"".equals(strPageNum)){
            pageNum=Integer.parseInt(strPageNum);
        }
        ConsultationService consultationService=new ConsultationService();
        PageInfo<Consultation> pageInfo=consultationService.list(pageNum,pageSize);
        //拆开放置  单独的  也可存一个作用域  第一行不要
        req.setAttribute("consultationList",pageInfo.getList());
        req.setAttribute("pageInfo",pageInfo);
        req.getRequestDispatcher("/consultationList.jsp").forward(req,resp);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }
}
